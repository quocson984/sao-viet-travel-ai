export async function POST(request: Request) {
  if (process.env.SPIKE_HOSTED === '1') {
    return new Response(null, { status: 404 });
  }
  let body: unknown;
  try {
    body = await request.json();
  } catch {
    return Response.json({ message: 'Yêu cầu phải là JSON hợp lệ.' }, { status: 400 });
  }
  if (typeof body !== 'object' || body === null || !('scenario' in body) ||
      typeof body.scenario !== 'string') {
    return Response.json({ message: 'Chọn một ca thử MOCK hợp lệ.' }, { status: 400 });
  }

  try {
    const upstream = await fetch('http://127.0.0.1:3023/spike/tour', {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({ scenario: body.scenario }),
      signal: AbortSignal.timeout(2_000),
    });
    return Response.json(await upstream.json(), { status: upstream.status });
  } catch {
    return Response.json({ message: 'Không nhận được phản hồi từ NestJS local.' }, { status: 502 });
  }
}
