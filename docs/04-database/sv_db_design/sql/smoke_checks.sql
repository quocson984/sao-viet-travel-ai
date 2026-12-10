-- Runtime catalog assertions. NOT EXECUTED in the authoring environment.
-- Apply after both migrations to an otherwise isolated PostgreSQL schema.
DO $$
DECLARE n integer;
BEGIN
 SELECT count(*) INTO n FROM information_schema.tables
 WHERE table_schema='public' AND table_type='BASE TABLE'
 AND table_name <> '_prisma_migrations';
 IF n <> 40 THEN RAISE EXCEPTION 'Expected 40 application tables, got %',n; END IF;
 SELECT count(*) INTO n FROM pg_constraint c JOIN pg_namespace s ON s.oid=c.connamespace
 WHERE s.nspname='public' AND c.contype='f' AND c.conname LIKE 'fk_%';
 IF n <> 105 THEN RAISE EXCEPTION 'Expected 105 named FK constraints, got %',n; END IF;
 SELECT count(*) INTO n FROM pg_type t JOIN pg_namespace s ON s.oid=t.typnamespace
 WHERE s.nspname='public' AND t.typtype='e';
 IF n <> 17 THEN RAISE EXCEPTION 'Expected 17 application enums, got %',n; END IF;
 SELECT count(*) INTO n FROM information_schema.views WHERE table_schema='public'
 AND table_name IN ('v_public_tours','v_public_journeys','v_public_posts');
 IF n <> 3 THEN RAISE EXCEPTION 'Expected 3 public projection views, got %',n; END IF;
 RAISE NOTICE 'Catalog counts matched. This does NOT prove application or concurrency correctness.';
END $$;
