import assert from "node:assert/strict";
import { randomUUID } from "node:crypto";
import test from "node:test";
import pg from "pg";

test("reference roles are present and a second session cannot see a rolled-back role name", async () => {
  const url = process.env.DIRECT_DATABASE_URL;
  assert.equal(process.env.APP_ENV, "test");
  assert.ok(url && new URL(url).pathname.endsWith("_test"));
  const writer = new pg.Client({ connectionString: url });
  const reader = new pg.Client({ connectionString: url });
  try {
    await writer.connect();
    await reader.connect();
    const original = await reader.query("SELECT name FROM roles WHERE code='OPERATOR'");
    assert.equal(original.rowCount, 1);
    await writer.query("BEGIN");
    const marker = randomUUID();
    await writer.query("UPDATE roles SET name=$1 WHERE code='OPERATOR'", [marker]);
    const visibleName = async () => (await reader.query("SELECT name FROM roles WHERE code='OPERATOR'")).rows[0].name;
    assert.equal(await visibleName(), original.rows[0].name);
    await writer.query("ROLLBACK");
    assert.equal(await visibleName(), original.rows[0].name);
  } finally {
    await Promise.allSettled([writer.end(), reader.end()]);
  }
});
