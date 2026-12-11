import assert from "node:assert/strict";
import { spawn } from "node:child_process";
import { once } from "node:events";
import { setTimeout as delay } from "node:timers/promises";
import test from "node:test";

async function startApi(t, port, databaseUrl) {
  const server = spawn(process.execPath, ["apps/api/dist/main.js"], {
    env: { ...process.env, PORT: String(port), DATABASE_URL: databaseUrl },
    stdio: "ignore",
  });
  t.after(async () => {
    if (server.exitCode === null && server.signalCode === null) {
      const exited = once(server, "exit");
      server.kill();
      await exited;
    }
  });
  const origin = `http://127.0.0.1:${port}`;
  for (let attempt = 0; attempt < 100; attempt++) {
    if (server.exitCode !== null) throw new Error("API exited during startup");
    if (await fetch(`${origin}/health/live`).then(r => r.ok).catch(() => false)) return origin;
    await delay(100);
  }
  throw new Error("Local API did not start");
}

async function check(origin, path, expected) {
  const response = await fetch(origin + path, { signal: AbortSignal.timeout(5000) });
  assert.equal(response.status, expected);
  assert.equal(response.headers.get("cache-control"), "no-store");
  const id = response.headers.get("x-request-id");
  assert.match(id, /^[0-9a-f-]{36}$/);
  const body = await response.json();
  if (expected === 200) assert.deepEqual(body, { status: "ok" });
  else assert.deepEqual(body, { code: "DEPENDENCY_UNAVAILABLE", message: "Database unavailable", requestId: id });
}

test("liveness survives unavailable database, readiness returns sanitized 503", async t => {
  const origin = await startApi(t, 43181, "postgres://127.0.0.1:1/unavailable");
  await check(origin, "/health/live", 200);
  await check(origin, "/health/ready", 503);
});

test("readiness accepts the migrated test database", async t => {
  assert.ok(process.env.DATABASE_URL, "Set DATABASE_URL to the migrated test database");
  const origin = await startApi(t, 43182, process.env.DATABASE_URL);
  await check(origin, "/health/ready", 200);
});

test("readiness rejects a database connection without the migration catalog", async t => {
  const url = new URL(process.env.DATABASE_URL);
  url.searchParams.set("options", "-c search_path=pg_catalog");
  const origin = await startApi(t, 43183, url.href);
  await check(origin, "/health/ready", 503);
});
