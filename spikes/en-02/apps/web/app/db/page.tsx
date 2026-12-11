'use client';

import { useState, type FormEvent } from 'react';

export default function DatabaseProbe() {
  const [pending, setPending] = useState(false);
  const [result, setResult] = useState<string>();

  async function run(event: FormEvent<HTMLFormElement>) {
    event.preventDefault();
    const accessToken = String(new FormData(event.currentTarget).get('accessToken') ?? '');
    const started = performance.now();
    setPending(true);
    setResult(undefined);
    try {
      const response = await fetch('/api/spike/db', {
        method: 'POST',
        headers: { 'x-spike-access-token': accessToken },
        signal: AbortSignal.timeout(90_000),
      });
      const data = await response.json();
      setResult(JSON.stringify({
        status: response.status,
        endToEndMs: Math.round(performance.now() - started),
        data,
      }, null, 2));
    } catch {
      setResult('Chưa nhận được kết quả JSON trong thời hạn của phép thử.');
    } finally {
      setPending(false);
    }
  }

  return (
    <main>
      <h1>Kiểm tra PostgreSQL</h1>
      <p>Đọc bản ghi A01 qua Next.js và NestJS.</p>
      <form onSubmit={run}>
        <label htmlFor="accessToken">Mã truy cập</label>
        <input id="accessToken" name="accessToken" type="password" autoComplete="off" required />
        <button disabled={pending}>{pending ? 'Đang kiểm tra…' : 'Đọc bản ghi thử'}</button>
      </form>
      <section aria-live="polite" aria-busy={pending}>{result && <pre>{result}</pre>}</section>
    </main>
  );
}
