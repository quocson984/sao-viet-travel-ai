'use client';

import { useState, type FormEvent } from 'react';

const scenarios = {
  valid: 'Tour hợp lệ',
  'invalid-json': 'JSON bị cắt',
  'invalid-schema': 'JSON thiếu trường',
  'wrong-days': 'Sai số ngày',
  overlap: 'Trùng giờ hoạt động',
  quota: 'Vượt quota (429)',
  timeout: 'Hết thời gian sau khi gửi',
  'retry-once': 'Lỗi tạm thời rồi thành công',
  'retry-exhausted': 'Lỗi tạm thời cả hai lượt',
};

export default function Page() {
  const [scenario, setScenario] = useState('valid');
  const [pending, setPending] = useState(false);
  const [result, setResult] = useState<{ status: number; data: unknown }>();

  async function run(event: FormEvent<HTMLFormElement>) {
    event.preventDefault();
    setPending(true);
    setResult(undefined);
    try {
      const response = await fetch('/api/spike', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ scenario }),
      });
      setResult({ status: response.status, data: await response.json() });
    } catch {
      setResult({ status: 0, data: { message: 'Không đọc được phản hồi từ mẫu thử.' } });
    } finally {
      setPending(false);
    }
  }

  return (
    <main>
      <h1>Thử nghiệm AI local</h1>
      <p>Fixture A01 · Đà Lạt 3 ngày 2 đêm · 40 khách · Chế độ MOCK</p>
      <form onSubmit={run}>
        <label htmlFor="scenario">Ca thử</label>
        <select id="scenario" value={scenario} disabled={pending}
          onChange={(event) => setScenario(event.target.value)}>
          {Object.entries(scenarios).map(([value, label]) =>
            <option value={value} key={value}>{label}</option>)}
        </select>
        <button disabled={pending}>{pending ? 'Đang chạy…' : 'Chạy ca thử'}</button>
      </form>
      <section aria-live="polite" aria-busy={pending}>
        {result && <>
          <h2>{result.status ? `Kết quả HTTP ${result.status}` : 'Lỗi kết nối'}</h2>
          <pre>{JSON.stringify(result.data, null, 2)}</pre>
        </>}
      </section>
    </main>
  );
}
