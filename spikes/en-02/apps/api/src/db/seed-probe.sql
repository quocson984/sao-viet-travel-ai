BEGIN;
CREATE SCHEMA IF NOT EXISTS en02_probe;
CREATE TABLE IF NOT EXISTS en02_probe.tours (
  fixture text PRIMARY KEY,
  title text NOT NULL,
  days integer NOT NULL,
  guests integer NOT NULL
);
INSERT INTO en02_probe.tours (fixture, title, days, guests)
VALUES ('A01', 'Đà Lạt 3N2Đ', 3, 40)
ON CONFLICT (fixture) DO NOTHING;
COMMIT;
