-- Custom PostgreSQL invariants. Review with the matching Prisma migration.

BEGIN;

CREATE UNIQUE INDEX uq_tour_one_working_revision ON tour_revisions (tour_id) WHERE status IN ('DRAFT','PENDING_REVIEW','REJECTED');

CREATE UNIQUE INDEX uq_journey_one_working_revision ON journey_revisions (journey_id) WHERE status IN ('DRAFT','PENDING_REVIEW','REJECTED');

CREATE UNIQUE INDEX uq_post_one_working_revision ON post_revisions (post_id) WHERE status IN ('DRAFT','PENDING_REVIEW','REJECTED');

CREATE UNIQUE INDEX uq_ai_active_prompt ON ai_prompt_templates (kind) WHERE is_active;

CREATE UNIQUE INDEX uq_privacy_active_real ON privacy_notices ((true)) WHERE is_active AND NOT is_demo;

CREATE UNIQUE INDEX uq_lead_event_version ON lead_events (lead_id, result_version);


CREATE FUNCTION svta_touch_updated_at() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN NEW.updated_at := clock_timestamp(); RETURN NEW; END $$;

CREATE FUNCTION svta_guard_revision() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE ignored text[] := ARRAY['status','edit_version','updated_at','submitted_by','submitted_at','reviewed_by','reviewed_at','review_comment','published_at'];
BEGIN
  IF TG_OP = 'INSERT' THEN
    IF NEW.status <> 'DRAFT' OR NEW.published_at IS NOT NULL OR NEW.edit_version <> 1 THEN
      RAISE EXCEPTION 'REVISION_MUST_START_DRAFT' USING ERRCODE='23514';
    END IF;
    RETURN NEW;
  END IF;
  IF TG_OP = 'DELETE' THEN
    RAISE EXCEPTION 'REVISION_PHYSICAL_DELETE_FORBIDDEN' USING ERRCODE='23514';
  END IF;
  IF NEW.id <> OLD.id OR NEW.revision_no <> OLD.revision_no
     OR (to_jsonb(NEW)->>TG_ARGV[0]) IS DISTINCT FROM (to_jsonb(OLD)->>TG_ARGV[0]) THEN
    RAISE EXCEPTION 'REVISION_IDENTITY_IMMUTABLE' USING ERRCODE='23514';
  END IF;
  IF NEW.edit_version <> OLD.edit_version + 1 THEN
    RAISE EXCEPTION 'REVISION_VERSION_MUST_INCREMENT' USING ERRCODE='23514';
  END IF;
  IF OLD.status <> 'DRAFT' AND ((to_jsonb(NEW) - ignored) IS DISTINCT FROM (to_jsonb(OLD) - ignored)) THEN
    RAISE EXCEPTION 'FROZEN_REVISION_PAYLOAD' USING ERRCODE='23514';
  END IF;
  IF OLD.published_at IS NOT NULL AND (
       NEW.published_at IS DISTINCT FROM OLD.published_at
       OR NEW.status NOT IN ('PUBLISHED','ARCHIVED')
       OR (to_jsonb(NEW) - ARRAY['status','edit_version','updated_at']) IS DISTINCT FROM
          (to_jsonb(OLD) - ARRAY['status','edit_version','updated_at'])) THEN
    RAISE EXCEPTION 'PUBLISHED_SNAPSHOT_IMMUTABLE' USING ERRCODE='23514';
  END IF;
  IF NEW.status IS DISTINCT FROM OLD.status AND NOT (
       (OLD.status='DRAFT' AND NEW.status='PENDING_REVIEW') OR
       (OLD.status='PENDING_REVIEW' AND NEW.status IN ('DRAFT','REJECTED','PUBLISHED')) OR
       (OLD.status='REJECTED' AND NEW.status='DRAFT') OR
       (OLD.status='PUBLISHED' AND NEW.status='ARCHIVED')) THEN
    RAISE EXCEPTION 'CONTENT_TRANSITION_NOT_ALLOWED' USING ERRCODE='23514';
  END IF;
  IF NEW.status='PENDING_REVIEW' AND (NEW.title IS NULL OR btrim(NEW.title)='' OR NEW.slug_id IS NULL OR NEW.submitted_by IS NULL OR NEW.submitted_at IS NULL) THEN
    RAISE EXCEPTION 'SUBMISSION_METADATA_REQUIRED' USING ERRCODE='23514';
  END IF;
  IF NEW.status='REJECTED' AND (NEW.review_comment IS NULL OR btrim(NEW.review_comment)='') THEN
    RAISE EXCEPTION 'REJECTION_REASON_REQUIRED' USING ERRCODE='23514';
  END IF;
  IF NEW.status='PUBLISHED' AND (NEW.reviewed_by IS NULL OR NEW.reviewed_at IS NULL OR NEW.published_at IS NULL) THEN
    RAISE EXCEPTION 'PUBLICATION_METADATA_REQUIRED' USING ERRCODE='23514';
  END IF;
  RETURN NEW;
END $$;

-- Every child mutation locks the owning revision. The service MUST also CAS its
-- edit_version before all parent/child writes in the same short transaction.
CREATE FUNCTION svta_guard_revision_child() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE row_data jsonb; parent_id uuid; old_parent text; owner_rev uuid; st content_status; pub timestamptz;
BEGIN
  row_data := CASE WHEN TG_OP='DELETE' THEN to_jsonb(OLD) ELSE to_jsonb(NEW) END;
  parent_id := (row_data->>TG_ARGV[1])::uuid;
  IF TG_OP='UPDATE' AND (to_jsonb(OLD)->>TG_ARGV[1]) IS DISTINCT FROM (to_jsonb(NEW)->>TG_ARGV[1]) THEN
    RAISE EXCEPTION 'CHILD_PARENT_IMMUTABLE' USING ERRCODE='23514';
  END IF;
  IF TG_ARGV[1]='day_id' THEN
    SELECT revision_id INTO owner_rev FROM tour_itinerary_days WHERE id=parent_id;
  ELSE owner_rev := parent_id;
  END IF;
  EXECUTE format('SELECT status, published_at FROM %I WHERE id=$1 FOR UPDATE', TG_ARGV[0])
    INTO st,pub USING owner_rev;
  IF st IS NULL OR st <> 'DRAFT' OR pub IS NOT NULL THEN
    RAISE EXCEPTION 'CHILD_REQUIRES_EDITABLE_DRAFT' USING ERRCODE='23514';
  END IF;
  IF TG_OP='DELETE' THEN RETURN OLD; END IF;
  RETURN NEW;
END $$;

CREATE FUNCTION svta_activity_no_overlap() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF NEW.start_minute IS NOT NULL AND EXISTS (
    SELECT 1 FROM tour_activities a WHERE a.day_id=NEW.day_id AND a.id<>NEW.id
    AND a.start_minute IS NOT NULL
    AND NEW.start_minute < a.end_minute AND a.start_minute < NEW.end_minute
  ) THEN RAISE EXCEPTION 'ACTIVITY_TIME_OVERLAP' USING ERRCODE='23514'; END IF;
  RETURN NEW;
END $$;

CREATE FUNCTION svta_check_public_pointer() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE owner_id uuid; ptr uuid; st content_status; pub timestamptz;
BEGIN
  owner_id := CASE WHEN TG_ARGV[3]='root' THEN NEW.id ELSE (to_jsonb(NEW)->>TG_ARGV[2])::uuid END;
  EXECUTE format('SELECT published_revision_id FROM %I WHERE id=$1',TG_ARGV[0]) INTO ptr USING owner_id;
  IF ptr IS NOT NULL THEN
    EXECUTE format('SELECT status,published_at FROM %I WHERE id=$1 AND %I=$2',TG_ARGV[1],TG_ARGV[2])
      INTO st,pub USING ptr,owner_id;
    IF st IS DISTINCT FROM 'PUBLISHED'::content_status OR pub IS NULL THEN
      RAISE EXCEPTION 'INVALID_PUBLIC_POINTER' USING ERRCODE='23514';
    END IF;
  END IF;
  RETURN NULL;
END $$;

CREATE FUNCTION svta_guard_prompt() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF (to_jsonb(NEW)-'is_active') IS DISTINCT FROM (to_jsonb(OLD)-'is_active') THEN
    RAISE EXCEPTION 'CREATE_NEW_PROMPT_VERSION' USING ERRCODE='23514';
  END IF;
  RETURN NEW;
END $$;

CREATE FUNCTION svta_guard_lead_transition() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
 IF TG_OP='INSERT' THEN
   IF NEW.status <> 'NEW' THEN RAISE EXCEPTION 'LEAD_STARTS_NEW' USING ERRCODE='23514'; END IF;
   IF NOT NEW.is_demo AND NOT EXISTS (
     SELECT 1 FROM site_settings s JOIN privacy_notices p ON p.id=NEW.privacy_notice_id
     WHERE s.id=1 AND s.real_leads_enabled AND p.is_active AND NOT p.is_demo
       AND p.approved_at IS NOT NULL
   ) THEN RAISE EXCEPTION 'REAL_LEADS_RELEASE_GATE_CLOSED' USING ERRCODE='23514'; END IF;
   RETURN NEW;
 END IF;
 IF NEW.row_version <> OLD.row_version+1 THEN
   RAISE EXCEPTION 'LEAD_VERSION_MUST_INCREMENT' USING ERRCODE='23514';
 END IF;
 IF NEW.status IS DISTINCT FROM OLD.status AND NOT (
    (OLD.status='NEW' AND NEW.status IN ('CONTACTED','CONSULTING','CLOSED')) OR
    (OLD.status='CONTACTED' AND NEW.status IN ('CONSULTING','CONVERTED','CLOSED')) OR
    (OLD.status='CONSULTING' AND NEW.status IN ('CONTACTED','CONVERTED','CLOSED')) OR
    (OLD.status='CONVERTED' AND NEW.status='CLOSED') OR
    (OLD.status='CLOSED' AND NEW.status='NEW')
 ) THEN RAISE EXCEPTION 'LEAD_TRANSITION_NOT_ALLOWED' USING ERRCODE='23514'; END IF;
 RETURN NEW;
END $$;

-- This is consistency validation, not authentication. API derives actor from session.
CREATE FUNCTION svta_check_lead_event() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE previous_status lead_status; ev lead_events%ROWTYPE;
BEGIN
 IF TG_OP='UPDATE' AND NEW.status=OLD.status THEN RETURN NULL; END IF;
 previous_status := CASE WHEN TG_OP='INSERT' THEN NULL ELSE OLD.status END;
 SELECT * INTO ev FROM lead_events WHERE lead_id=NEW.id AND result_version=NEW.row_version
   AND from_status IS NOT DISTINCT FROM previous_status AND to_status=NEW.status;
 IF NOT FOUND THEN RAISE EXCEPTION 'LEAD_EVENT_REQUIRED' USING ERRCODE='23514'; END IF;
 IF previous_status='CLOSED' AND NEW.status='NEW' THEN
   IF ev.reason IS NULL OR btrim(ev.reason)='' OR NOT EXISTS (
      SELECT 1 FROM users u JOIN user_roles ur ON ur.user_id=u.id JOIN roles r ON r.id=ur.role_id
      WHERE u.id=ev.actor_id AND u.status='ACTIVE' AND u.deleted_at IS NULL AND r.code='ADMIN'
   ) THEN RAISE EXCEPTION 'ADMIN_REOPEN_REASON_REQUIRED' USING ERRCODE='23514'; END IF;
 END IF;
 RETURN NULL;
END $$;


CREATE TRIGGER z_touch BEFORE UPDATE ON users FOR EACH ROW EXECUTE FUNCTION svta_touch_updated_at();

CREATE TRIGGER z_touch BEFORE UPDATE ON tour_categories FOR EACH ROW EXECUTE FUNCTION svta_touch_updated_at();

CREATE TRIGGER z_touch BEFORE UPDATE ON destinations FOR EACH ROW EXECUTE FUNCTION svta_touch_updated_at();

CREATE TRIGGER z_touch BEFORE UPDATE ON post_categories FOR EACH ROW EXECUTE FUNCTION svta_touch_updated_at();

CREATE TRIGGER z_touch BEFORE UPDATE ON media FOR EACH ROW EXECUTE FUNCTION svta_touch_updated_at();

CREATE TRIGGER z_touch BEFORE UPDATE ON tours FOR EACH ROW EXECUTE FUNCTION svta_touch_updated_at();

CREATE TRIGGER z_touch BEFORE UPDATE ON journeys FOR EACH ROW EXECUTE FUNCTION svta_touch_updated_at();

CREATE TRIGGER z_touch BEFORE UPDATE ON posts FOR EACH ROW EXECUTE FUNCTION svta_touch_updated_at();

CREATE TRIGGER z_touch BEFORE UPDATE ON tour_revisions FOR EACH ROW EXECUTE FUNCTION svta_touch_updated_at();

CREATE TRIGGER z_touch BEFORE UPDATE ON journey_revisions FOR EACH ROW EXECUTE FUNCTION svta_touch_updated_at();

CREATE TRIGGER z_touch BEFORE UPDATE ON post_revisions FOR EACH ROW EXECUTE FUNCTION svta_touch_updated_at();

CREATE TRIGGER z_touch BEFORE UPDATE ON ai_settings FOR EACH ROW EXECUTE FUNCTION svta_touch_updated_at();

CREATE TRIGGER z_touch BEFORE UPDATE ON ai_quota_buckets FOR EACH ROW EXECUTE FUNCTION svta_touch_updated_at();

CREATE TRIGGER z_touch BEFORE UPDATE ON marketing_assets FOR EACH ROW EXECUTE FUNCTION svta_touch_updated_at();

CREATE TRIGGER z_touch BEFORE UPDATE ON leads FOR EACH ROW EXECUTE FUNCTION svta_touch_updated_at();

CREATE TRIGGER z_touch BEFORE UPDATE ON site_settings FOR EACH ROW EXECUTE FUNCTION svta_touch_updated_at();

CREATE TRIGGER z_touch BEFORE UPDATE ON idempotency_records FOR EACH ROW EXECUTE FUNCTION svta_touch_updated_at();

CREATE TRIGGER a_guard_revision BEFORE INSERT OR UPDATE OR DELETE ON tour_revisions FOR EACH ROW EXECUTE FUNCTION svta_guard_revision('tour_id');

CREATE CONSTRAINT TRIGGER ck_public_pointer AFTER INSERT OR UPDATE ON tours DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION svta_check_public_pointer('tours','tour_revisions','tour_id','root');

CREATE CONSTRAINT TRIGGER ck_public_revision AFTER INSERT OR UPDATE ON tour_revisions DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION svta_check_public_pointer('tours','tour_revisions','tour_id','revision');

CREATE TRIGGER a_guard_revision BEFORE INSERT OR UPDATE OR DELETE ON journey_revisions FOR EACH ROW EXECUTE FUNCTION svta_guard_revision('journey_id');

CREATE CONSTRAINT TRIGGER ck_public_pointer AFTER INSERT OR UPDATE ON journeys DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION svta_check_public_pointer('journeys','journey_revisions','journey_id','root');

CREATE CONSTRAINT TRIGGER ck_public_revision AFTER INSERT OR UPDATE ON journey_revisions DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION svta_check_public_pointer('journeys','journey_revisions','journey_id','revision');

CREATE TRIGGER a_guard_revision BEFORE INSERT OR UPDATE OR DELETE ON post_revisions FOR EACH ROW EXECUTE FUNCTION svta_guard_revision('post_id');

CREATE CONSTRAINT TRIGGER ck_public_pointer AFTER INSERT OR UPDATE ON posts DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION svta_check_public_pointer('posts','post_revisions','post_id','root');

CREATE CONSTRAINT TRIGGER ck_public_revision AFTER INSERT OR UPDATE ON post_revisions DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION svta_check_public_pointer('posts','post_revisions','post_id','revision');

CREATE TRIGGER a_guard_child BEFORE INSERT OR UPDATE OR DELETE ON tour_itinerary_days FOR EACH ROW EXECUTE FUNCTION svta_guard_revision_child('tour_revisions','revision_id');

CREATE TRIGGER a_guard_child BEFORE INSERT OR UPDATE OR DELETE ON tour_activities FOR EACH ROW EXECUTE FUNCTION svta_guard_revision_child('tour_revisions','day_id');

CREATE TRIGGER a_guard_child BEFORE INSERT OR UPDATE OR DELETE ON tour_destinations FOR EACH ROW EXECUTE FUNCTION svta_guard_revision_child('tour_revisions','revision_id');

CREATE TRIGGER a_guard_child BEFORE INSERT OR UPDATE OR DELETE ON tour_media FOR EACH ROW EXECUTE FUNCTION svta_guard_revision_child('tour_revisions','revision_id');

CREATE TRIGGER a_guard_child BEFORE INSERT OR UPDATE OR DELETE ON journey_destinations FOR EACH ROW EXECUTE FUNCTION svta_guard_revision_child('journey_revisions','revision_id');

CREATE TRIGGER a_guard_child BEFORE INSERT OR UPDATE OR DELETE ON journey_media FOR EACH ROW EXECUTE FUNCTION svta_guard_revision_child('journey_revisions','revision_id');

CREATE TRIGGER a_guard_child BEFORE INSERT OR UPDATE OR DELETE ON journey_testimonials FOR EACH ROW EXECUTE FUNCTION svta_guard_revision_child('journey_revisions','revision_id');

CREATE TRIGGER a_guard_child BEFORE INSERT OR UPDATE OR DELETE ON post_media FOR EACH ROW EXECUTE FUNCTION svta_guard_revision_child('post_revisions','revision_id');

CREATE TRIGGER b_no_overlap BEFORE INSERT OR UPDATE ON tour_activities FOR EACH ROW EXECUTE FUNCTION svta_activity_no_overlap();

CREATE TRIGGER a_guard_prompt BEFORE UPDATE ON ai_prompt_templates FOR EACH ROW EXECUTE FUNCTION svta_guard_prompt();

CREATE TRIGGER a_guard_lead BEFORE INSERT OR UPDATE ON leads FOR EACH ROW EXECUTE FUNCTION svta_guard_lead_transition();

CREATE CONSTRAINT TRIGGER ck_lead_event AFTER INSERT OR UPDATE ON leads DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION svta_check_lead_event();


CREATE FUNCTION svta_media_publishable(target uuid) RETURNS boolean LANGUAGE sql STABLE AS $$
 SELECT EXISTS (
  SELECT 1 FROM media m WHERE m.id=target AND m.deleted_at IS NULL AND m.rights_status='APPROVED'
  AND (m.consent_id IS NULL OR EXISTS (
    SELECT 1 FROM consent_records c WHERE c.id=m.consent_id AND c.purpose='PUBLIC_IMAGE'
    AND c.status='GRANTED' AND (c.expires_at IS NULL OR c.expires_at>now())
  ))
 );
$$;
CREATE FUNCTION svta_consent_valid(target uuid, expected_purpose consent_purpose) RETURNS boolean LANGUAGE sql STABLE AS $$
 SELECT EXISTS (SELECT 1 FROM consent_records c WHERE c.id=target AND c.purpose=expected_purpose
  AND c.status='GRANTED' AND (c.expires_at IS NULL OR c.expires_at>now()));
$$;

CREATE VIEW v_public_tours AS
 SELECT t.id, r.id AS revision_id, s.slug, r.title, r.summary, r.body_html,
   r.departure,r.days,r.nights,r.category_id,r.theme,r.highlights,r.included,r.excluded,r.notes,r.policies,
   r.team_building,r.gala_dinner,r.price_mode,
   CASE WHEN r.price_mode='REFERENCE' THEN r.reference_price_vnd ELSE NULL END AS reference_price_vnd,
   r.cover_media_id,r.cover_alt,r.social_media_id,r.seo_title,r.seo_description,r.published_at,t.is_featured
 FROM tours t JOIN tour_revisions r ON r.id=t.published_revision_id AND r.tour_id=t.id
 JOIN slug_registry s ON s.id=r.slug_id AND s.tour_id=t.id
 WHERE r.status='PUBLISHED' AND t.deleted_at IS NULL AND t.archived_at IS NULL AND NOT t.is_demo
 AND svta_media_publishable(r.cover_media_id)
 AND (r.social_media_id IS NULL OR svta_media_publishable(r.social_media_id))
 AND NOT EXISTS (SELECT 1 FROM tour_media tm WHERE tm.revision_id=r.id AND NOT svta_media_publishable(tm.media_id));

CREATE VIEW v_public_journeys AS
 SELECT j.id,r.id AS revision_id,s.slug,r.title,r.summary,r.body_html,r.start_date,r.end_date,
   r.guest_count,CASE WHEN r.show_group_name THEN r.group_name ELSE NULL END AS group_name,
   r.cover_media_id,r.cover_alt,r.social_media_id,r.seo_title,r.seo_description,r.published_at
 FROM journeys j JOIN journey_revisions r ON r.id=j.published_revision_id AND r.journey_id=j.id
 JOIN slug_registry s ON s.id=r.slug_id AND s.journey_id=j.id
 WHERE r.status='PUBLISHED' AND j.deleted_at IS NULL AND j.archived_at IS NULL AND NOT j.is_demo
 AND svta_media_publishable(r.cover_media_id)
 AND (r.social_media_id IS NULL OR svta_media_publishable(r.social_media_id))
 AND (NOT r.show_group_name OR svta_consent_valid(r.group_consent_id,'PUBLIC_GROUP'))
 AND NOT EXISTS (SELECT 1 FROM journey_media jm WHERE jm.revision_id=r.id AND NOT svta_media_publishable(jm.media_id))
 AND NOT EXISTS (SELECT 1 FROM journey_testimonials x WHERE x.revision_id=r.id AND x.show_public
   AND NOT svta_consent_valid(x.consent_id,'PUBLIC_TESTIMONIAL'));

CREATE VIEW v_public_posts AS
 SELECT p.id,r.id AS revision_id,s.slug,r.title,r.summary,r.body_html,r.category_id,
   r.cover_media_id,r.cover_alt,r.social_media_id,r.seo_title,r.seo_description,r.published_at
 FROM posts p JOIN post_revisions r ON r.id=p.published_revision_id AND r.post_id=p.id
 JOIN slug_registry s ON s.id=r.slug_id AND s.post_id=p.id
 WHERE r.status='PUBLISHED' AND p.deleted_at IS NULL AND p.archived_at IS NULL AND NOT p.is_demo
 AND svta_media_publishable(r.cover_media_id)
 AND (r.social_media_id IS NULL OR svta_media_publishable(r.social_media_id))
 AND NOT EXISTS (SELECT 1 FROM post_media pm WHERE pm.revision_id=r.id AND NOT svta_media_publishable(pm.media_id));

-- Stable slug reservations and media binaries cannot mutate behind a published snapshot.
CREATE FUNCTION svta_guard_slug() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN RAISE EXCEPTION 'SLUG_RESERVATION_IMMUTABLE' USING ERRCODE='23514'; END $$;
CREATE TRIGGER a_guard_slug BEFORE UPDATE OR DELETE ON slug_registry
FOR EACH ROW EXECUTE FUNCTION svta_guard_slug();

CREATE FUNCTION svta_guard_media_binary() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
 IF NEW.storage_provider IS DISTINCT FROM OLD.storage_provider
 OR NEW.storage_key IS DISTINCT FROM OLD.storage_key
 OR NEW.mime_type IS DISTINCT FROM OLD.mime_type
 OR NEW.byte_size IS DISTINCT FROM OLD.byte_size
 OR NEW.width IS DISTINCT FROM OLD.width OR NEW.height IS DISTINCT FROM OLD.height
 OR NEW.checksum_sha256 IS DISTINCT FROM OLD.checksum_sha256
 THEN RAISE EXCEPTION 'UPLOAD_NEW_MEDIA_ID_FOR_NEW_BINARY' USING ERRCODE='23514'; END IF;
 RETURN NEW;
END $$;
CREATE TRIGGER a_guard_media_binary BEFORE UPDATE ON media
FOR EACH ROW EXECUTE FUNCTION svta_guard_media_binary();

-- Views are DTO foundations, not the only security control. API still validates
-- RBAC, sanitizes HTML, resolves approved media, and filters inactive taxonomy.
-- Production excludes demo rows. Staging may use a separate explicitly gated
-- demo projection; never weaken the production views globally.
COMMIT;
