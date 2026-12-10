
-- Reference snippets for NestJS transactions, not one batch to execute.
-- Parameter $1 etc must be bound by pg/Prisma. The service handles affected-row checks.

-- 1. CAS before modifying tour revision or its children; zero rows => HTTP 409.
UPDATE tour_revisions
SET edit_version=edit_version+1, facts_verified_by=NULL, facts_verified_at=NULL,
    price_confirmed_by=NULL, price_confirmed_at=NULL
WHERE id=$1::uuid AND tour_id=$2::uuid AND edit_version=$3::integer
  AND status='DRAFT' AND published_at IS NULL
RETURNING id, edit_version;
-- Apply child inserts/deletes/updates and audit in the same transaction.
-- Never continue if the UPDATE returned zero rows.

-- 2. Serialize root publication/fork revision-number allocation.
SELECT id,published_revision_id,row_version FROM tours WHERE id=$1::uuid FOR UPDATE;
-- Lock revision next. Validate exact expected edit_version and all publish gates.
-- Update revision to PUBLISHED, swap pointer, insert audit + outbox, then COMMIT.
-- No AI, storage HTTP request, or Next.js revalidation inside this transaction.

-- 3. Reserve one provider attempt conservatively and atomically.
UPDATE ai_quota_buckets SET used_count=used_count+1
WHERE id=$1::uuid AND window_start<=now() AND window_end>now()
  AND used_count<limit_count RETURNING id,used_count;
-- Zero rows => stop before calling provider. Insert ai_attempts in this transaction.
-- COMMIT, then call provider outside transaction. Timeout does not refund quota.

-- 4. Key claim. Only the inserter executes the operation.
INSERT INTO idempotency_records(scope,actor_scope,key_hash,request_hash,expires_at)
VALUES ($1,$2,$3,$4,now()+interval '24 hours')
ON CONFLICT(scope,actor_scope,key_hash) DO NOTHING RETURNING id;
-- Conflict: compare request_hash, caller identity, status, lease, and expiry.
-- COMPLETED returns same minimal result. Different payload => 409.
-- PROCESSING => retry-after; UNKNOWN AI dispatch must not be blindly reissued.

-- 5. Lead transition + history + audit, all in one short transaction.
UPDATE leads SET status=$1::lead_status,row_version=row_version+1
WHERE id=$2::uuid AND status=$3::lead_status AND row_version=$4::integer
RETURNING id,row_version;
-- Insert lead_events using old/new statuses, authenticated actor and returned version.
-- CLOSED -> NEW additionally requires Admin + reason.

-- 6. Outbox work claim. Process side effects only after committing claim.
WITH next_event AS (
 SELECT id FROM outbox_events
 WHERE status IN ('PENDING','FAILED') AND available_at<=now()
 ORDER BY available_at,id FOR UPDATE SKIP LOCKED LIMIT 1
)
UPDATE outbox_events o SET status='PROCESSING',attempts=attempts+1,
 lease_until=now()+interval '2 minutes'
FROM next_event n WHERE o.id=n.id RETURNING o.*;
-- Expired PROCESSING leases need a bounded recovery path. Consumers deduplicate by event_key.
