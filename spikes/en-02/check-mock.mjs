import assert from 'node:assert/strict';

const web = 'http://127.0.0.1:3022';
const api = 'http://127.0.0.1:3023';
const health = await fetch(`${api}/spike/health`);
assert.equal(health.status, 200);
assert.deepEqual(await health.json(), { status: 'ok', mode: 'MOCK' });
const page = await fetch(web);
assert.equal(page.status, 200);
assert.match(await page.text(), /Fixture A01/);

const scenarios = [
  { name: 'valid', status: 200, attempts: 1 },
  { name: 'invalid-json', status: 422, attempts: 1, code: 'AI_INVALID_JSON' },
  { name: 'invalid-schema', status: 422, attempts: 1, code: 'AI_INVALID_SCHEMA' },
  { name: 'wrong-days', status: 422, attempts: 1, code: 'AI_INVALID_ITINERARY' },
  { name: 'overlap', status: 422, attempts: 1, code: 'AI_INVALID_ITINERARY' },
  { name: 'quota', status: 429, attempts: 1, code: 'AI_QUOTA_EXCEEDED' },
  { name: 'timeout', status: 504, attempts: 1, code: 'AI_TIMEOUT', outcome: 'UNKNOWN' },
  { name: 'retry-once', status: 200, attempts: 2 },
  { name: 'retry-exhausted', status: 503, attempts: 2, code: 'AI_UNAVAILABLE' },
];

for (const scenario of scenarios) {
  const response = await fetch(`${web}/api/spike`, {
    method: 'POST',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify({ scenario: scenario.name }),
  });
  const body = await response.json();
  assert.equal(response.status, scenario.status, JSON.stringify(body));
  assert.equal(body.mode, 'MOCK');
  assert.equal(body.fixture, 'A01');
  assert.equal(body.attempts, scenario.attempts);
  assert.equal(body.reservedSlots, scenario.attempts);
  assert.equal(body.code, scenario.code);
  assert.equal(body.outcome, scenario.outcome ?? (response.ok ? 'SUCCEEDED' : 'FAILED'));
  if (response.ok) {
    assert.deepEqual(body.output.itinerary.map((day) => day.dayNo), [1, 2, 3]);
    assert.match(body.output.title, /Đà Lạt/);
    assert.ok(body.output.teamBuilding && body.output.galaDinner);
  } else {
    assert.equal(body.output, undefined);
  }
  if (scenario.name === 'invalid-schema') {
    assert.ok(body.details.some((detail) => detail.includes('title')));
  }
  if (scenario.name === 'timeout') assert.ok(body.elapsedMs >= 280);
  console.log(`PASS ${scenario.name}  HTTP ${response.status}  attempts=${body.attempts}  mock_ms=${body.elapsedMs}`);
}
