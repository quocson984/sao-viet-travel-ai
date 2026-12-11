import { readFile } from "node:fs/promises";
import pg from "pg";

const files = { reference: "seed_reference.sql", demo: "seed_demo.sql", smoke: "smoke_checks.sql" };
const action = process.argv[2];
if (!Object.hasOwn(files, action) || !process.env.DIRECT_DATABASE_URL) {
  throw new Error("Select reference, demo or smoke and set DIRECT_DATABASE_URL");
}
if (action === "demo" && (!["dev", "test", "staging"].includes(process.env.APP_ENV) || process.env.ALLOW_DEMO_SEED !== "true")) {
  throw new Error("Demo seed requires an explicitly enabled dev/test/staging environment");
}
const db = new pg.Client({ connectionString: process.env.DIRECT_DATABASE_URL });
await db.connect();
try {
  if (action === "demo") await db.query("SELECT set_config('svta.allow_demo_seed','yes',false)");
  const file = new URL(`../docs/04-database/sv_db_design/sql/${files[action]}`, import.meta.url);
  await db.query(await readFile(file, "utf8"));
  console.log(`${action} passed`);
} finally {
  await db.end();
}
