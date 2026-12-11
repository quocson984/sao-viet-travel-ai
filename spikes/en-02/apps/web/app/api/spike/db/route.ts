import { createHash, randomUUID, timingSafeEqual } from 'node:crypto';

export async function POST(request: Request) {
  const accessToken = process.env.SPIKE_ACCESS_TOKEN;
  const internalToken = process.env.SPIKE_INTERNAL_TOKEN;
  const origin = process.env.SPIKE_API_ORIGIN ?? 'http://127.0.0.1:3023';
  if (!accessToken || !internalToken || accessToken.length < 24 || internalToken.length < 24 ||
      (process.env.SPIKE_HOSTED === '1' && !origin.startsWith('https://'))) {
    return Response.json({ message: 'Phép thử chưa được cấu hình.' }, { status: 503 });
  }

  const supplied = request.headers.get('x-spike-access-token');
  const digest = (value: string) => createHash('sha256').update(value).digest();
  if (!supplied || !timingSafeEqual(digest(accessToken), digest(supplied))) {
    return Response.json({ message: 'Mã truy cập phép thử không hợp lệ.' }, { status: 401 });
  }

  const requestId = randomUUID();
  const start = performance.now();
  const deadline = AbortSignal.timeout(75_000);
  try {
    const upstream = await fetch(new URL('/spike/db', origin), {
      method: 'POST',
      headers: { 'x-spike-internal-token': internalToken, 'x-request-id': requestId },
      redirect: 'error',
      cache: 'no-store',
      signal: deadline,
    });
    const data = await upstream.json();
    const apiMs = Math.round(performance.now() - start);
    console.info(JSON.stringify({ requestId, status: upstream.status, apiMs, databaseMs: data.databaseMs }));
    return Response.json({ ...data, requestId, apiMs }, { status: upstream.status });
  } catch {
    const status = deadline.aborted ? 504 : 502;
    const apiMs = Math.round(performance.now() - start);
    console.warn(JSON.stringify({ requestId, status, apiMs }));
    return Response.json({ requestId, apiMs, message: 'Chưa nhận được kết quả từ NestJS.' }, { status });
  }
}
