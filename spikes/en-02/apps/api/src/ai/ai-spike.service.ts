import { performance } from 'node:perf_hooks';
import { setTimeout as delay } from 'node:timers/promises';
import { HttpException, Injectable } from '@nestjs/common';
import Ajv2020 from 'ajv/dist/2020';
import fixture from '../fixtures/A01.json';
import schema from '../schemas/outputs/TourSuggestion.json';

const scenarios = [
  'valid', 'invalid-json', 'invalid-schema', 'wrong-days', 'overlap',
  'quota', 'timeout', 'retry-once', 'retry-exhausted',
] as const;
type Scenario = (typeof scenarios)[number];

export function parseScenario(value: unknown) {
  return scenarios.find((scenario) => scenario === value);
}

type TourSuggestion = Pick<typeof fixture.referenceOutput, 'teamBuilding' | 'galaDinner'> & {
  itinerary: {
    dayNo: number;
    activities: { startMinute?: number | null; endMinute?: number | null }[];
  }[];
};

const validateTour = new Ajv2020({ allErrors: true }).compile<TourSuggestion>(schema);
const mockDeadlineMs = 300;

class MockProviderError extends Error {
  constructor(readonly kind: 'quota' | 'transient') {
    super(kind);
  }
}

async function requestMock(scenario: Scenario, attempt: number, signal: AbortSignal) {
  if (scenario === 'timeout') {
    await delay(1_000, undefined, { signal });
  }
  if (scenario === 'quota') {
    throw new MockProviderError('quota');
  }
  if (scenario === 'retry-exhausted' || (scenario === 'retry-once' && attempt === 1)) {
    throw new MockProviderError('transient');
  }

  const output = structuredClone(fixture.referenceOutput);
  switch (scenario) {
    case 'invalid-json':
      return '{"title":';
    case 'invalid-schema': {
      const { title, ...withoutTitle } = output;
      return JSON.stringify(withoutTitle);
    }
    case 'wrong-days':
      output.itinerary.pop();
      break;
    case 'overlap':
      output.itinerary[0].activities[1].startMinute = 720;
      break;
  }
  return JSON.stringify(output);
}

function businessError(tour: TourSuggestion) {
  if (tour.itinerary.length !== fixture.request.days ||
      tour.itinerary.some((day, index) => day.dayNo !== index + 1)) {
    return 'Lịch trình phải có đúng ba ngày, đánh số liên tiếp.';
  }
  if (!tour.teamBuilding || !tour.galaDinner) {
    return 'Fixture yêu cầu cả Team Building và Gala Dinner.';
  }
  for (const day of tour.itinerary) {
    let previousEnd = 0;
    for (const { startMinute, endMinute } of day.activities) {
      if (startMinute == null || endMinute == null) continue;
      if (endMinute <= startMinute || startMinute < previousEnd) {
        return `Giờ hoạt động ngày ${day.dayNo} bị trùng hoặc sai thứ tự.`;
      }
      previousEnd = endMinute;
    }
  }
}

@Injectable()
export class AiSpikeService {
  async run(scenario: Scenario) {
    const startedAt = performance.now();
    const deadline = AbortSignal.timeout(mockDeadlineMs);
    let attempts = 0;
    const evidence = () => ({
      mode: 'MOCK',
      fixture: fixture.id,
      scenario,
      attempts,
      reservedSlots: attempts,
      elapsedMs: Math.round(performance.now() - startedAt),
    });
    const fail = (
      status: number,
      code: string,
      message: string,
      outcome = 'FAILED',
      details?: string[],
    ): never => {
      throw new HttpException({ ...evidence(), code, message, outcome, details }, status);
    };

    let raw: string;
    while (true) {
      attempts += 1;
      try {
        raw = await requestMock(scenario, attempts, deadline);
        break;
      } catch (error) {
        if (deadline.aborted) {
          fail(504, 'AI_TIMEOUT', 'Chưa xác định được kết quả. Hãy giữ thông tin đã nhập.', 'UNKNOWN');
        }
        if (error instanceof MockProviderError) {
          if (error.kind === 'quota') {
            fail(429, 'AI_QUOTA_EXCEEDED', 'Đã chạm giới hạn AI giả lập.');
          }
          if (attempts === 1 && performance.now() - startedAt < mockDeadlineMs) {
            continue;
          }
          fail(503, 'AI_UNAVAILABLE', 'Dịch vụ AI giả lập vẫn lỗi sau một lần thử lại.');
        }
        throw error;
      }
    }

    let output: unknown;
    try {
      output = JSON.parse(raw);
    } catch {
      fail(422, 'AI_INVALID_JSON', 'Phản hồi giả lập không đọc được dưới dạng JSON.');
    }
    if (!validateTour(output)) {
      return fail(
        422,
        'AI_INVALID_SCHEMA',
        'Phản hồi giả lập sai cấu trúc tour.',
        'FAILED',
        validateTour.errors?.map((error) => `${error.instancePath || '/'} ${error.message}`),
      );
    }
    const issue = businessError(output);
    if (issue) {
      fail(422, 'AI_INVALID_ITINERARY', issue);
    }
    return { ...evidence(), outcome: 'SUCCEEDED', output };
  }
}
