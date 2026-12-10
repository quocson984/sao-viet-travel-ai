-- Non-destructive reference seed. No staff account or live AI is enabled.
BEGIN;
INSERT INTO roles(code,name) VALUES
 ('OPERATOR','Operator'),('MARKETING','Marketing'),('ADMIN','Admin')
ON CONFLICT(code) DO NOTHING;
INSERT INTO ai_settings(id) VALUES (1) ON CONFLICT(id) DO NOTHING;
INSERT INTO site_settings(id,brand_name,tagline) VALUES (1,'Sao Viet Tourism',
 'KET NOI HANH TRINH - NANG TAM TRAI NGHIEM') ON CONFLICT(id) DO NOTHING;
COMMIT;
