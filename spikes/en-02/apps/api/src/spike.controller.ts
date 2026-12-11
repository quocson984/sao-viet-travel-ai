import { createHash, randomUUID, timingSafeEqual } from 'node:crypto';
import { BadRequestException, Body, Controller, Get, Headers, HttpCode, NotFoundException, Post, UnauthorizedException } from '@nestjs/common';
import { AiSpikeService, parseScenario } from './ai/ai-spike.service';
import { DbProbeService } from './db/db-probe.service';

@Controller('spike')
export class SpikeController {
  constructor(private readonly ai: AiSpikeService, private readonly db: DbProbeService) {}

  @Get('health')
  health() {
    return { status: 'ok', mode: process.env.SPIKE_HOSTED === '1' ? 'HOSTING_PROBE' : 'MOCK' };
  }

  @Post('db')
  @HttpCode(200)
  readDatabase(
    @Headers('x-spike-internal-token') supplied: string | undefined,
    @Headers('x-request-id') incomingId: string | undefined,
  ) {
    const expected = process.env.SPIKE_INTERNAL_TOKEN;
    const digest = (value: string) => createHash('sha256').update(value).digest();
    if (!expected || expected.length < 24 || !supplied ||
        !timingSafeEqual(digest(expected), digest(supplied))) {
      throw new UnauthorizedException('Cần khóa truy cập của phép thử.');
    }
    const requestId = incomingId && /^[a-f0-9]{8}(?:-[a-f0-9]{4}){3}-[a-f0-9]{12}$/i.test(incomingId)
      ? incomingId : randomUUID();
    return this.db.readA01(requestId);
  }

  @Post('tour')
  @HttpCode(200)
  runTour(@Body() body: { scenario?: unknown } | undefined) {
    if (process.env.SPIKE_HOSTED === '1') {
      throw new NotFoundException();
    }
    const scenario = parseScenario(body?.scenario);
    if (!scenario) {
      throw new BadRequestException('Chọn một ca thử MOCK hợp lệ.');
    }
    return this.ai.run(scenario);
  }
}
