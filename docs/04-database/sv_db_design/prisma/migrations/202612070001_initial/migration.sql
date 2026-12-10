-- SVTA-DB-001 v1.0 | PostgreSQL 17 compatibility target.

-- Apply only to an empty development database; review before production.

BEGIN;

CREATE TYPE "role_code" AS ENUM ('OPERATOR', 'MARKETING', 'ADMIN');

CREATE TYPE "user_status" AS ENUM ('ACTIVE', 'DISABLED');

CREATE TYPE "content_kind" AS ENUM ('TOUR', 'JOURNEY', 'POST');

CREATE TYPE "content_status" AS ENUM ('DRAFT', 'PENDING_REVIEW', 'REJECTED', 'PUBLISHED', 'ARCHIVED');

CREATE TYPE "price_mode" AS ENUM ('HIDDEN', 'CONTACT', 'REFERENCE');

CREATE TYPE "consent_purpose" AS ENUM ('PUBLIC_IMAGE', 'PUBLIC_GROUP', 'PUBLIC_TESTIMONIAL');

CREATE TYPE "consent_status" AS ENUM ('GRANTED', 'REVOKED');

CREATE TYPE "media_rights_status" AS ENUM ('UNVERIFIED', 'APPROVED', 'REVOKED');

CREATE TYPE "ai_kind" AS ENUM ('TOUR', 'TOUR_SECTION', 'MARKETING', 'PORTFOLIO', 'REWRITE', 'SEO');

CREATE TYPE "ai_status" AS ENUM ('RUNNING', 'SUCCEEDED', 'FAILED', 'BLOCKED', 'UNKNOWN');

CREATE TYPE "ai_attempt_status" AS ENUM ('STARTED', 'SUCCEEDED', 'FAILED', 'UNKNOWN');

CREATE TYPE "marketing_channel" AS ENUM ('FACEBOOK', 'ZALO', 'WEBSITE', 'SHORT_VIDEO');

CREATE TYPE "lead_kind" AS ENUM ('CONSULTATION', 'CUSTOM_TOUR');

CREATE TYPE "lead_status" AS ENUM ('NEW', 'CONTACTED', 'CONSULTING', 'CONVERTED', 'CLOSED');

CREATE TYPE "actor_kind" AS ENUM ('USER', 'GUEST', 'SYSTEM');

CREATE TYPE "idempotency_status" AS ENUM ('PROCESSING', 'COMPLETED', 'FAILED', 'UNKNOWN');

CREATE TYPE "outbox_status" AS ENUM ('PENDING', 'PROCESSING', 'DELIVERED', 'FAILED');

CREATE TABLE "users" (
  "id" uuid NOT NULL DEFAULT gen_random_uuid(),
  "email" varchar(254) NOT NULL,
  "username" varchar(80) NOT NULL,
  "display_name" varchar(160) NOT NULL,
  "password_hash" text NOT NULL,
  "status" "user_status" NOT NULL DEFAULT 'DISABLED',
  "auth_version" integer NOT NULL DEFAULT 1,
  "last_login_at" timestamptz(3),
  "deleted_at" timestamptz(3),
  "created_at" timestamptz(3) NOT NULL DEFAULT now(),
  "updated_at" timestamptz(3) NOT NULL DEFAULT now(),
  CONSTRAINT "pk_users" PRIMARY KEY ("id"),
  CONSTRAINT "uq_users_1" UNIQUE ("email"),
  CONSTRAINT "uq_users_2" UNIQUE ("username"),
  CONSTRAINT "ck_users_1" CHECK (email = lower(email)),
  CONSTRAINT "ck_users_2" CHECK (username = lower(username)),
  CONSTRAINT "ck_users_3" CHECK (auth_version >= 1)
);

CREATE TABLE "roles" (
  "id" uuid NOT NULL DEFAULT gen_random_uuid(),
  "code" "role_code" NOT NULL,
  "name" varchar(80) NOT NULL,
  "created_at" timestamptz(3) NOT NULL DEFAULT now(),
  CONSTRAINT "pk_roles" PRIMARY KEY ("id"),
  CONSTRAINT "uq_roles_1" UNIQUE ("code")
);

CREATE TABLE "user_roles" (
  "user_id" uuid NOT NULL,
  "role_id" uuid NOT NULL,
  "assigned_by" uuid,
  "assigned_at" timestamptz(3) NOT NULL DEFAULT now(),
  CONSTRAINT "pk_user_roles" PRIMARY KEY ("user_id", "role_id")
);

CREATE TABLE "refresh_tokens" (
  "id" uuid NOT NULL DEFAULT gen_random_uuid(),
  "user_id" uuid NOT NULL,
  "token_hash" char(64) NOT NULL,
  "family_id" uuid NOT NULL,
  "replaced_by_id" uuid,
  "auth_version" integer NOT NULL,
  "expires_at" timestamptz(3) NOT NULL,
  "revoked_at" timestamptz(3),
  "created_at" timestamptz(3) NOT NULL DEFAULT now(),
  CONSTRAINT "pk_refresh_tokens" PRIMARY KEY ("id"),
  CONSTRAINT "uq_refresh_tokens_1" UNIQUE ("token_hash"),
  CONSTRAINT "ck_refresh_tokens_1" CHECK (expires_at > created_at),
  CONSTRAINT "ck_refresh_tokens_2" CHECK (auth_version >= 1)
);

CREATE TABLE "password_reset_tokens" (
  "id" uuid NOT NULL DEFAULT gen_random_uuid(),
  "user_id" uuid NOT NULL,
  "token_hash" char(64) NOT NULL,
  "expires_at" timestamptz(3) NOT NULL,
  "used_at" timestamptz(3),
  "created_at" timestamptz(3) NOT NULL DEFAULT now(),
  CONSTRAINT "pk_password_reset_tokens" PRIMARY KEY ("id"),
  CONSTRAINT "uq_password_reset_tokens_1" UNIQUE ("token_hash"),
  CONSTRAINT "ck_password_reset_tokens_1" CHECK (expires_at > created_at)
);

CREATE TABLE "tour_categories" (
  "id" uuid NOT NULL DEFAULT gen_random_uuid(),
  "name" varchar(160) NOT NULL,
  "slug" varchar(180) NOT NULL,
  "description" text,
  "is_active" boolean NOT NULL DEFAULT true,
  "deleted_at" timestamptz(3),
  "created_at" timestamptz(3) NOT NULL DEFAULT now(),
  "updated_at" timestamptz(3) NOT NULL DEFAULT now(),
  CONSTRAINT "pk_tour_categories" PRIMARY KEY ("id"),
  CONSTRAINT "uq_tour_categories_1" UNIQUE ("slug"),
  CONSTRAINT "ck_tour_categories_1" CHECK (slug ~ '^[a-z0-9]+(-[a-z0-9]+)*$')
);

CREATE TABLE "destinations" (
  "id" uuid NOT NULL DEFAULT gen_random_uuid(),
  "name" varchar(160) NOT NULL,
  "slug" varchar(180) NOT NULL,
  "description" text,
  "is_active" boolean NOT NULL DEFAULT true,
  "deleted_at" timestamptz(3),
  "created_at" timestamptz(3) NOT NULL DEFAULT now(),
  "updated_at" timestamptz(3) NOT NULL DEFAULT now(),
  CONSTRAINT "pk_destinations" PRIMARY KEY ("id"),
  CONSTRAINT "uq_destinations_1" UNIQUE ("slug"),
  CONSTRAINT "ck_destinations_1" CHECK (slug ~ '^[a-z0-9]+(-[a-z0-9]+)*$')
);

CREATE TABLE "post_categories" (
  "id" uuid NOT NULL DEFAULT gen_random_uuid(),
  "name" varchar(160) NOT NULL,
  "slug" varchar(180) NOT NULL,
  "description" text,
  "is_active" boolean NOT NULL DEFAULT true,
  "deleted_at" timestamptz(3),
  "created_at" timestamptz(3) NOT NULL DEFAULT now(),
  "updated_at" timestamptz(3) NOT NULL DEFAULT now(),
  CONSTRAINT "pk_post_categories" PRIMARY KEY ("id"),
  CONSTRAINT "uq_post_categories_1" UNIQUE ("slug"),
  CONSTRAINT "ck_post_categories_1" CHECK (slug ~ '^[a-z0-9]+(-[a-z0-9]+)*$')
);

CREATE TABLE "consent_records" (
  "id" uuid NOT NULL DEFAULT gen_random_uuid(),
  "purpose" "consent_purpose" NOT NULL,
  "status" "consent_status" NOT NULL DEFAULT 'GRANTED',
  "evidence_ref" text NOT NULL,
  "recorded_by" uuid NOT NULL,
  "granted_at" timestamptz(3) NOT NULL,
  "expires_at" timestamptz(3),
  "revoked_at" timestamptz(3),
  "revoked_by" uuid,
  "created_at" timestamptz(3) NOT NULL DEFAULT now(),
  CONSTRAINT "pk_consent_records" PRIMARY KEY ("id"),
  CONSTRAINT "ck_consent_records_1" CHECK ((status = 'GRANTED' AND revoked_at IS NULL) OR (status = 'REVOKED' AND revoked_at IS NOT NULL)),
  CONSTRAINT "ck_consent_records_2" CHECK (expires_at IS NULL OR expires_at > granted_at)
);

CREATE TABLE "media" (
  "id" uuid NOT NULL DEFAULT gen_random_uuid(),
  "storage_provider" varchar(40) NOT NULL,
  "storage_key" text NOT NULL,
  "mime_type" varchar(40) NOT NULL,
  "byte_size" bigint NOT NULL,
  "width" integer NOT NULL,
  "height" integer NOT NULL,
  "checksum_sha256" char(64),
  "library_alt" text,
  "library_caption" text,
  "rights_status" "media_rights_status" NOT NULL DEFAULT 'UNVERIFIED',
  "rights_evidence_ref" text,
  "rights_verified_by" uuid,
  "rights_verified_at" timestamptz(3),
  "consent_id" uuid,
  "uploaded_by" uuid NOT NULL,
  "deleted_at" timestamptz(3),
  "deleted_by" uuid,
  "created_at" timestamptz(3) NOT NULL DEFAULT now(),
  "updated_at" timestamptz(3) NOT NULL DEFAULT now(),
  CONSTRAINT "pk_media" PRIMARY KEY ("id"),
  CONSTRAINT "uq_media_1" UNIQUE ("storage_provider", "storage_key"),
  CONSTRAINT "ck_media_1" CHECK (byte_size > 0),
  CONSTRAINT "ck_media_2" CHECK (width > 0 AND height > 0),
  CONSTRAINT "ck_media_3" CHECK (mime_type IN ('image/jpeg','image/png','image/webp')),
  CONSTRAINT "ck_media_4" CHECK (rights_status <> 'APPROVED' OR (rights_evidence_ref IS NOT NULL AND rights_verified_by IS NOT NULL AND rights_verified_at IS NOT NULL))
);

CREATE TABLE "tours" (
  "id" uuid NOT NULL DEFAULT gen_random_uuid(),
  "created_by" uuid NOT NULL,
  "published_revision_id" uuid,
  "row_version" integer NOT NULL DEFAULT 1,
  "is_demo" boolean NOT NULL DEFAULT true,
  "archived_at" timestamptz(3),
  "deleted_at" timestamptz(3),
  "deleted_by" uuid,
  "origin_generation_id" uuid,
  "is_featured" boolean NOT NULL DEFAULT false,
  "created_at" timestamptz(3) NOT NULL DEFAULT now(),
  "updated_at" timestamptz(3) NOT NULL DEFAULT now(),
  CONSTRAINT "pk_tours" PRIMARY KEY ("id"),
  CONSTRAINT "uq_tours_1" UNIQUE ("origin_generation_id"),
  CONSTRAINT "ck_tours_1" CHECK (row_version >= 1),
  CONSTRAINT "ck_tours_2" CHECK (deleted_at IS NULL OR published_revision_id IS NULL),
  CONSTRAINT "ck_tours_3" CHECK (archived_at IS NULL OR published_revision_id IS NULL),
  CONSTRAINT "ck_tours_4" CHECK (NOT is_featured OR published_revision_id IS NOT NULL)
);

CREATE TABLE "journeys" (
  "id" uuid NOT NULL DEFAULT gen_random_uuid(),
  "created_by" uuid NOT NULL,
  "published_revision_id" uuid,
  "row_version" integer NOT NULL DEFAULT 1,
  "is_demo" boolean NOT NULL DEFAULT true,
  "archived_at" timestamptz(3),
  "deleted_at" timestamptz(3),
  "deleted_by" uuid,
  "created_at" timestamptz(3) NOT NULL DEFAULT now(),
  "updated_at" timestamptz(3) NOT NULL DEFAULT now(),
  CONSTRAINT "pk_journeys" PRIMARY KEY ("id"),
  CONSTRAINT "ck_journeys_1" CHECK (row_version >= 1),
  CONSTRAINT "ck_journeys_2" CHECK (deleted_at IS NULL OR published_revision_id IS NULL),
  CONSTRAINT "ck_journeys_3" CHECK (archived_at IS NULL OR published_revision_id IS NULL)
);

CREATE TABLE "posts" (
  "id" uuid NOT NULL DEFAULT gen_random_uuid(),
  "created_by" uuid NOT NULL,
  "published_revision_id" uuid,
  "row_version" integer NOT NULL DEFAULT 1,
  "is_demo" boolean NOT NULL DEFAULT true,
  "archived_at" timestamptz(3),
  "deleted_at" timestamptz(3),
  "deleted_by" uuid,
  "created_at" timestamptz(3) NOT NULL DEFAULT now(),
  "updated_at" timestamptz(3) NOT NULL DEFAULT now(),
  CONSTRAINT "pk_posts" PRIMARY KEY ("id"),
  CONSTRAINT "ck_posts_1" CHECK (row_version >= 1),
  CONSTRAINT "ck_posts_2" CHECK (deleted_at IS NULL OR published_revision_id IS NULL),
  CONSTRAINT "ck_posts_3" CHECK (archived_at IS NULL OR published_revision_id IS NULL)
);

CREATE TABLE "tour_revisions" (
  "id" uuid NOT NULL DEFAULT gen_random_uuid(),
  "tour_id" uuid NOT NULL,
  "revision_no" integer NOT NULL,
  "edit_version" integer NOT NULL DEFAULT 1,
  "status" "content_status" NOT NULL DEFAULT 'DRAFT',
  "slug_id" uuid,
  "title" varchar(240),
  "summary" text,
  "body_html" text,
  "seo_title" varchar(200),
  "seo_description" varchar(500),
  "seo_keywords" text[] NOT NULL DEFAULT ARRAY[]::text[],
  "cover_media_id" uuid,
  "cover_alt" text,
  "social_media_id" uuid,
  "source_generation_id" uuid,
  "facts_verified_by" uuid,
  "facts_verified_at" timestamptz(3),
  "warning_resolutions" jsonb NOT NULL DEFAULT '[]'::jsonb,
  "submitted_by" uuid,
  "submitted_at" timestamptz(3),
  "reviewed_by" uuid,
  "reviewed_at" timestamptz(3),
  "review_comment" text,
  "published_at" timestamptz(3),
  "created_by" uuid NOT NULL,
  "category_id" uuid,
  "departure" varchar(240),
  "tour_type" varchar(80),
  "days" smallint,
  "nights" smallint,
  "group_size" integer,
  "target_budget_vnd" bigint,
  "price_mode" "price_mode" NOT NULL DEFAULT 'CONTACT',
  "reference_price_vnd" bigint,
  "price_confirmed_by" uuid,
  "price_confirmed_at" timestamptz(3),
  "theme" text,
  "highlights" text[] NOT NULL DEFAULT ARRAY[]::text[],
  "included" text[] NOT NULL DEFAULT ARRAY[]::text[],
  "excluded" text[] NOT NULL DEFAULT ARRAY[]::text[],
  "notes" text[] NOT NULL DEFAULT ARRAY[]::text[],
  "policies" text,
  "team_building" jsonb,
  "gala_dinner" jsonb,
  "created_at" timestamptz(3) NOT NULL DEFAULT now(),
  "updated_at" timestamptz(3) NOT NULL DEFAULT now(),
  CONSTRAINT "pk_tour_revisions" PRIMARY KEY ("id"),
  CONSTRAINT "uq_tour_revisions_1" UNIQUE ("tour_id", "revision_no"),
  CONSTRAINT "uq_tour_revisions_2" UNIQUE ("id", "tour_id"),
  CONSTRAINT "ck_tour_revisions_1" CHECK (revision_no >= 1 AND edit_version >= 1),
  CONSTRAINT "ck_tour_revisions_2" CHECK (days IS NULL OR days >= 1),
  CONSTRAINT "ck_tour_revisions_3" CHECK (nights IS NULL OR nights >= 0),
  CONSTRAINT "ck_tour_revisions_4" CHECK (days IS NULL OR nights IS NULL OR nights <= days),
  CONSTRAINT "ck_tour_revisions_5" CHECK (group_size IS NULL OR group_size >= 1),
  CONSTRAINT "ck_tour_revisions_6" CHECK (target_budget_vnd IS NULL OR target_budget_vnd > 0),
  CONSTRAINT "ck_tour_revisions_7" CHECK ((price_mode = 'REFERENCE' AND reference_price_vnd IS NOT NULL AND reference_price_vnd >= 0) OR (price_mode <> 'REFERENCE' AND reference_price_vnd IS NULL))
);

CREATE TABLE "tour_itinerary_days" (
  "id" uuid NOT NULL DEFAULT gen_random_uuid(),
  "revision_id" uuid NOT NULL,
  "day_no" smallint NOT NULL,
  "title" varchar(240),
  "summary" text,
  "meals" text[] NOT NULL DEFAULT ARRAY[]::text[],
  "accommodation" text,
  CONSTRAINT "pk_tour_itinerary_days" PRIMARY KEY ("id"),
  CONSTRAINT "uq_tour_itinerary_days_1" UNIQUE ("revision_id", "day_no"),
  CONSTRAINT "ck_tour_itinerary_days_1" CHECK (day_no >= 1)
);

CREATE TABLE "tour_activities" (
  "id" uuid NOT NULL DEFAULT gen_random_uuid(),
  "day_id" uuid NOT NULL,
  "position" integer NOT NULL,
  "start_minute" smallint,
  "end_minute" smallint,
  "description" text NOT NULL,
  "location_text" text,
  "requires_verification" boolean NOT NULL DEFAULT true,
  CONSTRAINT "pk_tour_activities" PRIMARY KEY ("id"),
  CONSTRAINT "uq_tour_activities_1" UNIQUE ("day_id", "position"),
  CONSTRAINT "ck_tour_activities_1" CHECK (position >= 1),
  CONSTRAINT "ck_tour_activities_2" CHECK ((start_minute IS NULL AND end_minute IS NULL) OR (start_minute IS NOT NULL AND end_minute IS NOT NULL AND start_minute >= 0 AND end_minute <= 1440 AND end_minute > start_minute))
);

CREATE TABLE "tour_destinations" (
  "revision_id" uuid NOT NULL,
  "destination_id" uuid NOT NULL,
  "position" integer NOT NULL,
  CONSTRAINT "pk_tour_destinations" PRIMARY KEY ("revision_id", "destination_id"),
  CONSTRAINT "uq_tour_destinations_1" UNIQUE ("revision_id", "position"),
  CONSTRAINT "ck_tour_destinations_1" CHECK (position >= 1)
);

CREATE TABLE "tour_media" (
  "id" uuid NOT NULL DEFAULT gen_random_uuid(),
  "revision_id" uuid NOT NULL,
  "media_id" uuid NOT NULL,
  "position" integer NOT NULL,
  "alt_text" text NOT NULL,
  "caption" text,
  CONSTRAINT "pk_tour_media" PRIMARY KEY ("id"),
  CONSTRAINT "uq_tour_media_1" UNIQUE ("revision_id", "media_id"),
  CONSTRAINT "uq_tour_media_2" UNIQUE ("revision_id", "position"),
  CONSTRAINT "ck_tour_media_1" CHECK (position >= 1)
);

CREATE TABLE "journey_revisions" (
  "id" uuid NOT NULL DEFAULT gen_random_uuid(),
  "journey_id" uuid NOT NULL,
  "revision_no" integer NOT NULL,
  "edit_version" integer NOT NULL DEFAULT 1,
  "status" "content_status" NOT NULL DEFAULT 'DRAFT',
  "slug_id" uuid,
  "title" varchar(240),
  "summary" text,
  "body_html" text,
  "seo_title" varchar(200),
  "seo_description" varchar(500),
  "seo_keywords" text[] NOT NULL DEFAULT ARRAY[]::text[],
  "cover_media_id" uuid,
  "cover_alt" text,
  "social_media_id" uuid,
  "source_generation_id" uuid,
  "facts_verified_by" uuid,
  "facts_verified_at" timestamptz(3),
  "warning_resolutions" jsonb NOT NULL DEFAULT '[]'::jsonb,
  "submitted_by" uuid,
  "submitted_at" timestamptz(3),
  "reviewed_by" uuid,
  "reviewed_at" timestamptz(3),
  "review_comment" text,
  "published_at" timestamptz(3),
  "created_by" uuid NOT NULL,
  "source_tour_id" uuid,
  "source_tour_revision_id" uuid,
  "start_date" date,
  "end_date" date,
  "group_name" text,
  "show_group_name" boolean NOT NULL DEFAULT false,
  "group_consent_id" uuid,
  "guest_count" integer,
  "activity_facts" jsonb NOT NULL DEFAULT '[]'::jsonb,
  "created_at" timestamptz(3) NOT NULL DEFAULT now(),
  "updated_at" timestamptz(3) NOT NULL DEFAULT now(),
  CONSTRAINT "pk_journey_revisions" PRIMARY KEY ("id"),
  CONSTRAINT "uq_journey_revisions_1" UNIQUE ("journey_id", "revision_no"),
  CONSTRAINT "uq_journey_revisions_2" UNIQUE ("id", "journey_id"),
  CONSTRAINT "ck_journey_revisions_1" CHECK (revision_no >= 1 AND edit_version >= 1),
  CONSTRAINT "ck_journey_revisions_2" CHECK (end_date IS NULL OR start_date IS NULL OR end_date >= start_date),
  CONSTRAINT "ck_journey_revisions_3" CHECK (guest_count IS NULL OR guest_count >= 1),
  CONSTRAINT "ck_journey_revisions_4" CHECK (source_tour_revision_id IS NULL OR source_tour_id IS NOT NULL),
  CONSTRAINT "ck_journey_revisions_5" CHECK (NOT show_group_name OR (group_name IS NOT NULL AND group_consent_id IS NOT NULL))
);

CREATE TABLE "journey_destinations" (
  "revision_id" uuid NOT NULL,
  "destination_id" uuid NOT NULL,
  "position" integer NOT NULL,
  CONSTRAINT "pk_journey_destinations" PRIMARY KEY ("revision_id", "destination_id"),
  CONSTRAINT "uq_journey_destinations_1" UNIQUE ("revision_id", "position"),
  CONSTRAINT "ck_journey_destinations_1" CHECK (position >= 1)
);

CREATE TABLE "journey_media" (
  "id" uuid NOT NULL DEFAULT gen_random_uuid(),
  "revision_id" uuid NOT NULL,
  "media_id" uuid NOT NULL,
  "position" integer NOT NULL,
  "alt_text" text NOT NULL,
  "caption" text,
  CONSTRAINT "pk_journey_media" PRIMARY KEY ("id"),
  CONSTRAINT "uq_journey_media_1" UNIQUE ("revision_id", "media_id"),
  CONSTRAINT "uq_journey_media_2" UNIQUE ("revision_id", "position"),
  CONSTRAINT "ck_journey_media_1" CHECK (position >= 1)
);

CREATE TABLE "journey_testimonials" (
  "id" uuid NOT NULL DEFAULT gen_random_uuid(),
  "revision_id" uuid NOT NULL,
  "quote_text" text NOT NULL,
  "author_label" varchar(200),
  "source_evidence_ref" text NOT NULL,
  "consent_id" uuid,
  "show_public" boolean NOT NULL DEFAULT false,
  "position" integer NOT NULL,
  CONSTRAINT "pk_journey_testimonials" PRIMARY KEY ("id"),
  CONSTRAINT "uq_journey_testimonials_1" UNIQUE ("revision_id", "position"),
  CONSTRAINT "ck_journey_testimonials_1" CHECK (position >= 1),
  CONSTRAINT "ck_journey_testimonials_2" CHECK (NOT show_public OR consent_id IS NOT NULL)
);

CREATE TABLE "post_revisions" (
  "id" uuid NOT NULL DEFAULT gen_random_uuid(),
  "post_id" uuid NOT NULL,
  "revision_no" integer NOT NULL,
  "edit_version" integer NOT NULL DEFAULT 1,
  "status" "content_status" NOT NULL DEFAULT 'DRAFT',
  "slug_id" uuid,
  "title" varchar(240),
  "summary" text,
  "body_html" text,
  "seo_title" varchar(200),
  "seo_description" varchar(500),
  "seo_keywords" text[] NOT NULL DEFAULT ARRAY[]::text[],
  "cover_media_id" uuid,
  "cover_alt" text,
  "social_media_id" uuid,
  "source_generation_id" uuid,
  "facts_verified_by" uuid,
  "facts_verified_at" timestamptz(3),
  "warning_resolutions" jsonb NOT NULL DEFAULT '[]'::jsonb,
  "submitted_by" uuid,
  "submitted_at" timestamptz(3),
  "reviewed_by" uuid,
  "reviewed_at" timestamptz(3),
  "review_comment" text,
  "published_at" timestamptz(3),
  "created_by" uuid NOT NULL,
  "category_id" uuid,
  "source_marketing_asset_id" uuid,
  "created_at" timestamptz(3) NOT NULL DEFAULT now(),
  "updated_at" timestamptz(3) NOT NULL DEFAULT now(),
  CONSTRAINT "pk_post_revisions" PRIMARY KEY ("id"),
  CONSTRAINT "uq_post_revisions_1" UNIQUE ("post_id", "revision_no"),
  CONSTRAINT "uq_post_revisions_2" UNIQUE ("id", "post_id"),
  CONSTRAINT "ck_post_revisions_1" CHECK (revision_no >= 1 AND edit_version >= 1)
);

CREATE TABLE "post_media" (
  "id" uuid NOT NULL DEFAULT gen_random_uuid(),
  "revision_id" uuid NOT NULL,
  "media_id" uuid NOT NULL,
  "position" integer NOT NULL,
  "alt_text" text NOT NULL,
  "caption" text,
  CONSTRAINT "pk_post_media" PRIMARY KEY ("id"),
  CONSTRAINT "uq_post_media_1" UNIQUE ("revision_id", "media_id"),
  CONSTRAINT "uq_post_media_2" UNIQUE ("revision_id", "position"),
  CONSTRAINT "ck_post_media_1" CHECK (position >= 1)
);

CREATE TABLE "slug_registry" (
  "id" uuid NOT NULL DEFAULT gen_random_uuid(),
  "kind" "content_kind" NOT NULL,
  "slug" varchar(180) NOT NULL,
  "tour_id" uuid,
  "journey_id" uuid,
  "post_id" uuid,
  "created_at" timestamptz(3) NOT NULL DEFAULT now(),
  CONSTRAINT "pk_slug_registry" PRIMARY KEY ("id"),
  CONSTRAINT "uq_slug_registry_1" UNIQUE ("kind", "slug"),
  CONSTRAINT "uq_slug_registry_2" UNIQUE ("id", "tour_id"),
  CONSTRAINT "uq_slug_registry_3" UNIQUE ("id", "journey_id"),
  CONSTRAINT "uq_slug_registry_4" UNIQUE ("id", "post_id"),
  CONSTRAINT "ck_slug_registry_1" CHECK (slug ~ '^[a-z0-9]+(-[a-z0-9]+)*$'),
  CONSTRAINT "ck_slug_registry_2" CHECK ((kind='TOUR' AND tour_id IS NOT NULL AND journey_id IS NULL AND post_id IS NULL) OR (kind='JOURNEY' AND journey_id IS NOT NULL AND tour_id IS NULL AND post_id IS NULL) OR (kind='POST' AND post_id IS NOT NULL AND tour_id IS NULL AND journey_id IS NULL))
);

CREATE TABLE "ai_prompt_templates" (
  "id" uuid NOT NULL DEFAULT gen_random_uuid(),
  "kind" "ai_kind" NOT NULL,
  "version" integer NOT NULL,
  "template_text" text NOT NULL,
  "schema_version" varchar(40) NOT NULL,
  "schema_hash" char(64) NOT NULL,
  "is_active" boolean NOT NULL DEFAULT false,
  "created_by" uuid NOT NULL,
  "created_at" timestamptz(3) NOT NULL DEFAULT now(),
  CONSTRAINT "pk_ai_prompt_templates" PRIMARY KEY ("id"),
  CONSTRAINT "uq_ai_prompt_templates_1" UNIQUE ("kind", "version"),
  CONSTRAINT "ck_ai_prompt_templates_1" CHECK (version >= 1)
);

CREATE TABLE "ai_settings" (
  "id" integer NOT NULL DEFAULT 1,
  "enabled" boolean NOT NULL DEFAULT false,
  "provider" varchar(40),
  "model_id" varchar(160),
  "free_only" boolean NOT NULL DEFAULT true,
  "max_attempts" smallint NOT NULL DEFAULT 2,
  "timeout_seconds" integer NOT NULL DEFAULT 90,
  "request_limit_per_window" integer NOT NULL DEFAULT 0,
  "row_version" integer NOT NULL DEFAULT 1,
  "updated_by" uuid,
  "created_at" timestamptz(3) NOT NULL DEFAULT now(),
  "updated_at" timestamptz(3) NOT NULL DEFAULT now(),
  CONSTRAINT "pk_ai_settings" PRIMARY KEY ("id"),
  CONSTRAINT "ck_ai_settings_1" CHECK (id = 1),
  CONSTRAINT "ck_ai_settings_2" CHECK (max_attempts BETWEEN 1 AND 2),
  CONSTRAINT "ck_ai_settings_3" CHECK (timeout_seconds > 0),
  CONSTRAINT "ck_ai_settings_4" CHECK (request_limit_per_window >= 0),
  CONSTRAINT "ck_ai_settings_5" CHECK (NOT enabled OR (provider IS NOT NULL AND model_id IS NOT NULL AND request_limit_per_window > 0))
);

CREATE TABLE "ai_generations" (
  "id" uuid NOT NULL DEFAULT gen_random_uuid(),
  "requested_by" uuid NOT NULL,
  "kind" "ai_kind" NOT NULL,
  "status" "ai_status" NOT NULL DEFAULT 'RUNNING',
  "provider" varchar(40) NOT NULL,
  "model_id" varchar(160) NOT NULL,
  "is_mock" boolean NOT NULL DEFAULT true,
  "prompt_template_id" uuid NOT NULL,
  "schema_version" varchar(40) NOT NULL,
  "input_snapshot" jsonb NOT NULL,
  "source_snapshot" jsonb,
  "source_hash" char(64),
  "source_edit_version" integer,
  "source_tour_revision_id" uuid,
  "source_journey_revision_id" uuid,
  "source_post_revision_id" uuid,
  "parent_generation_id" uuid,
  "section_key" varchar(160),
  "output_snapshot" jsonb,
  "warnings" jsonb NOT NULL DEFAULT '[]'::jsonb,
  "error_code" varchar(80),
  "finished_at" timestamptz(3),
  "retention_until" timestamptz(3),
  "created_at" timestamptz(3) NOT NULL DEFAULT now(),
  CONSTRAINT "pk_ai_generations" PRIMARY KEY ("id"),
  CONSTRAINT "ck_ai_generations_1" CHECK (num_nonnulls(source_tour_revision_id,source_journey_revision_id,source_post_revision_id) <= 1),
  CONSTRAINT "ck_ai_generations_2" CHECK (status <> 'SUCCEEDED' OR (output_snapshot IS NOT NULL AND finished_at IS NOT NULL)),
  CONSTRAINT "ck_ai_generations_3" CHECK (source_edit_version IS NULL OR source_edit_version >= 1)
);

CREATE TABLE "ai_quota_buckets" (
  "id" uuid NOT NULL DEFAULT gen_random_uuid(),
  "scope_key" varchar(240) NOT NULL,
  "window_start" timestamptz(3) NOT NULL,
  "window_end" timestamptz(3) NOT NULL,
  "limit_count" integer NOT NULL,
  "used_count" integer NOT NULL DEFAULT 0,
  "created_at" timestamptz(3) NOT NULL DEFAULT now(),
  "updated_at" timestamptz(3) NOT NULL DEFAULT now(),
  CONSTRAINT "pk_ai_quota_buckets" PRIMARY KEY ("id"),
  CONSTRAINT "uq_ai_quota_buckets_1" UNIQUE ("scope_key", "window_start"),
  CONSTRAINT "ck_ai_quota_buckets_1" CHECK (window_end > window_start),
  CONSTRAINT "ck_ai_quota_buckets_2" CHECK (limit_count >= 0 AND used_count >= 0 AND used_count <= limit_count)
);

CREATE TABLE "ai_attempts" (
  "id" uuid NOT NULL DEFAULT gen_random_uuid(),
  "generation_id" uuid NOT NULL,
  "attempt_no" smallint NOT NULL,
  "quota_bucket_id" uuid,
  "status" "ai_attempt_status" NOT NULL DEFAULT 'STARTED',
  "provider_request_id" varchar(240),
  "input_tokens" bigint,
  "output_tokens" bigint,
  "reported_cost" numeric(18,8),
  "cost_currency" char(3),
  "error_code" varchar(80),
  "finished_at" timestamptz(3),
  "created_at" timestamptz(3) NOT NULL DEFAULT now(),
  CONSTRAINT "pk_ai_attempts" PRIMARY KEY ("id"),
  CONSTRAINT "uq_ai_attempts_1" UNIQUE ("generation_id", "attempt_no"),
  CONSTRAINT "ck_ai_attempts_1" CHECK (attempt_no BETWEEN 1 AND 2),
  CONSTRAINT "ck_ai_attempts_2" CHECK (input_tokens IS NULL OR input_tokens >= 0),
  CONSTRAINT "ck_ai_attempts_3" CHECK (output_tokens IS NULL OR output_tokens >= 0),
  CONSTRAINT "ck_ai_attempts_4" CHECK (reported_cost IS NULL OR reported_cost >= 0),
  CONSTRAINT "ck_ai_attempts_5" CHECK ((reported_cost IS NULL) = (cost_currency IS NULL))
);

CREATE TABLE "ai_applications" (
  "id" uuid NOT NULL DEFAULT gen_random_uuid(),
  "generation_id" uuid NOT NULL,
  "accepted_by" uuid NOT NULL,
  "tour_revision_id" uuid,
  "journey_revision_id" uuid,
  "post_revision_id" uuid,
  "section_key" varchar(160) NOT NULL,
  "expected_version" integer NOT NULL,
  "applied_version" integer NOT NULL,
  "patch_hash" char(64) NOT NULL,
  "request_id" uuid NOT NULL,
  "created_at" timestamptz(3) NOT NULL DEFAULT now(),
  CONSTRAINT "pk_ai_applications" PRIMARY KEY ("id"),
  CONSTRAINT "uq_ai_applications_1" UNIQUE ("request_id"),
  CONSTRAINT "ck_ai_applications_1" CHECK (num_nonnulls(tour_revision_id,journey_revision_id,post_revision_id) = 1),
  CONSTRAINT "ck_ai_applications_2" CHECK (expected_version >= 1 AND applied_version = expected_version + 1)
);

CREATE TABLE "marketing_assets" (
  "id" uuid NOT NULL DEFAULT gen_random_uuid(),
  "source_tour_revision_id" uuid NOT NULL,
  "source_edit_version" integer NOT NULL,
  "source_snapshot" jsonb NOT NULL,
  "generation_id" uuid,
  "channel" "marketing_channel" NOT NULL,
  "tone" varchar(80) NOT NULL,
  "length_code" varchar(20) NOT NULL,
  "title" text,
  "content" jsonb NOT NULL,
  "row_version" integer NOT NULL DEFAULT 1,
  "created_by" uuid NOT NULL,
  "deleted_at" timestamptz(3),
  "deleted_by" uuid,
  "created_at" timestamptz(3) NOT NULL DEFAULT now(),
  "updated_at" timestamptz(3) NOT NULL DEFAULT now(),
  CONSTRAINT "pk_marketing_assets" PRIMARY KEY ("id"),
  CONSTRAINT "ck_marketing_assets_1" CHECK (source_edit_version >= 1 AND row_version >= 1),
  CONSTRAINT "ck_marketing_assets_2" CHECK (length_code IN ('SHORT','MEDIUM','LONG'))
);

CREATE TABLE "privacy_notices" (
  "id" uuid NOT NULL DEFAULT gen_random_uuid(),
  "version" varchar(40) NOT NULL,
  "body_html" text NOT NULL,
  "content_hash" char(64) NOT NULL,
  "approved_by" uuid,
  "approved_at" timestamptz(3),
  "is_active" boolean NOT NULL DEFAULT false,
  "is_demo" boolean NOT NULL DEFAULT true,
  "created_at" timestamptz(3) NOT NULL DEFAULT now(),
  CONSTRAINT "pk_privacy_notices" PRIMARY KEY ("id"),
  CONSTRAINT "uq_privacy_notices_1" UNIQUE ("version"),
  CONSTRAINT "ck_privacy_notices_1" CHECK (NOT is_active OR (approved_by IS NOT NULL AND approved_at IS NOT NULL))
);

CREATE TABLE "leads" (
  "id" uuid NOT NULL DEFAULT gen_random_uuid(),
  "kind" "lead_kind" NOT NULL,
  "full_name" varchar(160),
  "phone" varchar(32),
  "email" varchar(254),
  "message" text,
  "departure" varchar(240),
  "requested_destinations" text[] NOT NULL DEFAULT ARRAY[]::text[],
  "days" smallint,
  "nights" smallint,
  "group_size" integer,
  "target_budget_vnd" bigint,
  "source_tour_id" uuid,
  "source_tour_revision_id" uuid,
  "source_path" varchar(500),
  "campaign" jsonb NOT NULL DEFAULT '{}'::jsonb,
  "privacy_notice_id" uuid NOT NULL,
  "consented_at" timestamptz(3) NOT NULL,
  "consent_withdrawn_at" timestamptz(3),
  "status" "lead_status" NOT NULL DEFAULT 'NEW',
  "assigned_to" uuid,
  "row_version" integer NOT NULL DEFAULT 1,
  "is_demo" boolean NOT NULL DEFAULT true,
  "anonymized_at" timestamptz(3),
  "created_at" timestamptz(3) NOT NULL DEFAULT now(),
  "updated_at" timestamptz(3) NOT NULL DEFAULT now(),
  CONSTRAINT "pk_leads" PRIMARY KEY ("id"),
  CONSTRAINT "ck_leads_1" CHECK (anonymized_at IS NOT NULL OR (full_name IS NOT NULL AND btrim(full_name) <> '' AND message IS NOT NULL AND btrim(message) <> '' AND (nullif(btrim(phone),'') IS NOT NULL OR nullif(btrim(email),'') IS NOT NULL))),
  CONSTRAINT "ck_leads_2" CHECK (anonymized_at IS NULL OR (full_name IS NULL AND phone IS NULL AND email IS NULL AND message IS NULL)),
  CONSTRAINT "ck_leads_3" CHECK (days IS NULL OR days >= 1),
  CONSTRAINT "ck_leads_4" CHECK (nights IS NULL OR nights >= 0),
  CONSTRAINT "ck_leads_5" CHECK (days IS NULL OR nights IS NULL OR nights <= days),
  CONSTRAINT "ck_leads_6" CHECK (group_size IS NULL OR group_size >= 1),
  CONSTRAINT "ck_leads_7" CHECK (target_budget_vnd IS NULL OR target_budget_vnd > 0),
  CONSTRAINT "ck_leads_8" CHECK (source_tour_revision_id IS NULL OR source_tour_id IS NOT NULL),
  CONSTRAINT "ck_leads_9" CHECK (row_version >= 1)
);

CREATE TABLE "lead_notes" (
  "id" uuid NOT NULL DEFAULT gen_random_uuid(),
  "lead_id" uuid NOT NULL,
  "author_id" uuid NOT NULL,
  "body" text,
  "redacted_at" timestamptz(3),
  "created_at" timestamptz(3) NOT NULL DEFAULT now(),
  CONSTRAINT "pk_lead_notes" PRIMARY KEY ("id"),
  CONSTRAINT "ck_lead_notes_1" CHECK ((redacted_at IS NULL AND body IS NOT NULL) OR (redacted_at IS NOT NULL AND body IS NULL))
);

CREATE TABLE "lead_events" (
  "id" uuid NOT NULL DEFAULT gen_random_uuid(),
  "lead_id" uuid NOT NULL,
  "from_status" "lead_status",
  "to_status" "lead_status" NOT NULL,
  "actor_id" uuid,
  "reason" text,
  "result_version" integer NOT NULL,
  "created_at" timestamptz(3) NOT NULL DEFAULT now(),
  CONSTRAINT "pk_lead_events" PRIMARY KEY ("id"),
  CONSTRAINT "ck_lead_events_1" CHECK (result_version >= 1)
);

CREATE TABLE "site_settings" (
  "id" integer NOT NULL DEFAULT 1,
  "brand_name" varchar(160) NOT NULL,
  "tagline" varchar(240),
  "logo_media_id" uuid,
  "public_profile" jsonb NOT NULL DEFAULT '{}'::jsonb,
  "real_leads_enabled" boolean NOT NULL DEFAULT false,
  "data_policy_approved_at" timestamptz(3),
  "production_approved_at" timestamptz(3),
  "approved_by" uuid,
  "row_version" integer NOT NULL DEFAULT 1,
  "updated_by" uuid,
  "created_at" timestamptz(3) NOT NULL DEFAULT now(),
  "updated_at" timestamptz(3) NOT NULL DEFAULT now(),
  CONSTRAINT "pk_site_settings" PRIMARY KEY ("id"),
  CONSTRAINT "ck_site_settings_1" CHECK (id=1),
  CONSTRAINT "ck_site_settings_2" CHECK (row_version >= 1),
  CONSTRAINT "ck_site_settings_3" CHECK (NOT real_leads_enabled OR (data_policy_approved_at IS NOT NULL AND production_approved_at IS NOT NULL AND approved_by IS NOT NULL))
);

CREATE TABLE "audit_logs" (
  "id" uuid NOT NULL DEFAULT gen_random_uuid(),
  "actor_kind" "actor_kind" NOT NULL,
  "actor_id" uuid,
  "action" varchar(120) NOT NULL,
  "entity_type" varchar(80) NOT NULL,
  "entity_id" uuid,
  "request_id" uuid NOT NULL,
  "result" varchar(40) NOT NULL,
  "changes_redacted" jsonb NOT NULL DEFAULT '{}'::jsonb,
  "created_at" timestamptz(3) NOT NULL DEFAULT now(),
  CONSTRAINT "pk_audit_logs" PRIMARY KEY ("id"),
  CONSTRAINT "ck_audit_logs_1" CHECK ((actor_kind='USER' AND actor_id IS NOT NULL) OR (actor_kind <> 'USER' AND actor_id IS NULL))
);

CREATE TABLE "idempotency_records" (
  "id" uuid NOT NULL DEFAULT gen_random_uuid(),
  "scope" varchar(120) NOT NULL,
  "actor_scope" varchar(200) NOT NULL,
  "key_hash" char(64) NOT NULL,
  "request_hash" char(64) NOT NULL,
  "status" "idempotency_status" NOT NULL DEFAULT 'PROCESSING',
  "resource_type" varchar(80),
  "resource_id" uuid,
  "response_minimal" jsonb,
  "lease_until" timestamptz(3),
  "expires_at" timestamptz(3) NOT NULL,
  "created_at" timestamptz(3) NOT NULL DEFAULT now(),
  "updated_at" timestamptz(3) NOT NULL DEFAULT now(),
  CONSTRAINT "pk_idempotency_records" PRIMARY KEY ("id"),
  CONSTRAINT "uq_idempotency_records_1" UNIQUE ("scope", "actor_scope", "key_hash"),
  CONSTRAINT "ck_idempotency_records_1" CHECK (expires_at > created_at)
);

CREATE TABLE "outbox_events" (
  "id" uuid NOT NULL DEFAULT gen_random_uuid(),
  "event_key" varchar(240) NOT NULL,
  "event_type" varchar(80) NOT NULL,
  "aggregate_type" varchar(80) NOT NULL,
  "aggregate_id" uuid NOT NULL,
  "payload" jsonb NOT NULL DEFAULT '{}'::jsonb,
  "status" "outbox_status" NOT NULL DEFAULT 'PENDING',
  "attempts" integer NOT NULL DEFAULT 0,
  "available_at" timestamptz(3) NOT NULL DEFAULT now(),
  "lease_until" timestamptz(3),
  "delivered_at" timestamptz(3),
  "last_error_code" varchar(80),
  "created_at" timestamptz(3) NOT NULL DEFAULT now(),
  CONSTRAINT "pk_outbox_events" PRIMARY KEY ("id"),
  CONSTRAINT "uq_outbox_events_1" UNIQUE ("event_key"),
  CONSTRAINT "ck_outbox_events_1" CHECK (attempts >= 0)
);

ALTER TABLE "user_roles" ADD CONSTRAINT "fk_user_roles_user_id" FOREIGN KEY ("user_id") REFERENCES "users" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE "user_roles" ADD CONSTRAINT "fk_user_roles_role_id" FOREIGN KEY ("role_id") REFERENCES "roles" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE "user_roles" ADD CONSTRAINT "fk_user_roles_assigned_by" FOREIGN KEY ("assigned_by") REFERENCES "users" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

CREATE INDEX "ix_user_roles_1" ON "user_roles" ("role_id");

CREATE INDEX "ix_user_roles_2" ON "user_roles" ("assigned_by");

ALTER TABLE "refresh_tokens" ADD CONSTRAINT "fk_refresh_tokens_user_id" FOREIGN KEY ("user_id") REFERENCES "users" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE "refresh_tokens" ADD CONSTRAINT "fk_refresh_tokens_replaced_by_id" FOREIGN KEY ("replaced_by_id") REFERENCES "refresh_tokens" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

CREATE INDEX "ix_refresh_tokens_1" ON "refresh_tokens" ("user_id", "expires_at");

CREATE INDEX "ix_refresh_tokens_2" ON "refresh_tokens" ("family_id");

CREATE INDEX "ix_refresh_tokens_3" ON "refresh_tokens" ("replaced_by_id");

ALTER TABLE "password_reset_tokens" ADD CONSTRAINT "fk_password_reset_tokens_user_id" FOREIGN KEY ("user_id") REFERENCES "users" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

CREATE INDEX "ix_password_reset_tokens_1" ON "password_reset_tokens" ("user_id", "expires_at");

ALTER TABLE "consent_records" ADD CONSTRAINT "fk_consent_records_recorded_by" FOREIGN KEY ("recorded_by") REFERENCES "users" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE "consent_records" ADD CONSTRAINT "fk_consent_records_revoked_by" FOREIGN KEY ("revoked_by") REFERENCES "users" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

CREATE INDEX "ix_consent_records_1" ON "consent_records" ("status", "expires_at");

CREATE INDEX "ix_consent_records_2" ON "consent_records" ("recorded_by");

CREATE INDEX "ix_consent_records_3" ON "consent_records" ("revoked_by");

ALTER TABLE "media" ADD CONSTRAINT "fk_media_uploaded_by" FOREIGN KEY ("uploaded_by") REFERENCES "users" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE "media" ADD CONSTRAINT "fk_media_rights_verified_by" FOREIGN KEY ("rights_verified_by") REFERENCES "users" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE "media" ADD CONSTRAINT "fk_media_deleted_by" FOREIGN KEY ("deleted_by") REFERENCES "users" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE "media" ADD CONSTRAINT "fk_media_consent_id" FOREIGN KEY ("consent_id") REFERENCES "consent_records" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

CREATE INDEX "ix_media_1" ON "media" ("uploaded_by", "created_at");

CREATE INDEX "ix_media_2" ON "media" ("consent_id");

CREATE INDEX "ix_media_3" ON "media" ("rights_verified_by");

CREATE INDEX "ix_media_4" ON "media" ("deleted_by");

ALTER TABLE "tours" ADD CONSTRAINT "fk_tours_created_by" FOREIGN KEY ("created_by") REFERENCES "users" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE "tours" ADD CONSTRAINT "fk_tours_deleted_by" FOREIGN KEY ("deleted_by") REFERENCES "users" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE "tours" ADD CONSTRAINT "fk_tours_published_revision_id_id" FOREIGN KEY ("published_revision_id", "id") REFERENCES "tour_revisions" ("id", "tour_id") ON DELETE NO ACTION ON UPDATE RESTRICT;

ALTER TABLE "tours" ADD CONSTRAINT "fk_tours_origin_generation_id" FOREIGN KEY ("origin_generation_id") REFERENCES "ai_generations" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

CREATE INDEX "ix_tours_1" ON "tours" ("created_by", "created_at");

CREATE INDEX "ix_tours_2" ON "tours" ("published_revision_id");

CREATE INDEX "ix_tours_3" ON "tours" ("deleted_by");

CREATE INDEX "ix_tours_4" ON "tours" ("published_revision_id", "id");

ALTER TABLE "journeys" ADD CONSTRAINT "fk_journeys_created_by" FOREIGN KEY ("created_by") REFERENCES "users" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE "journeys" ADD CONSTRAINT "fk_journeys_deleted_by" FOREIGN KEY ("deleted_by") REFERENCES "users" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE "journeys" ADD CONSTRAINT "fk_journeys_published_revision_id_id" FOREIGN KEY ("published_revision_id", "id") REFERENCES "journey_revisions" ("id", "journey_id") ON DELETE NO ACTION ON UPDATE RESTRICT;

CREATE INDEX "ix_journeys_1" ON "journeys" ("created_by", "created_at");

CREATE INDEX "ix_journeys_2" ON "journeys" ("published_revision_id");

CREATE INDEX "ix_journeys_3" ON "journeys" ("deleted_by");

CREATE INDEX "ix_journeys_4" ON "journeys" ("published_revision_id", "id");

ALTER TABLE "posts" ADD CONSTRAINT "fk_posts_created_by" FOREIGN KEY ("created_by") REFERENCES "users" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE "posts" ADD CONSTRAINT "fk_posts_deleted_by" FOREIGN KEY ("deleted_by") REFERENCES "users" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE "posts" ADD CONSTRAINT "fk_posts_published_revision_id_id" FOREIGN KEY ("published_revision_id", "id") REFERENCES "post_revisions" ("id", "post_id") ON DELETE NO ACTION ON UPDATE RESTRICT;

CREATE INDEX "ix_posts_1" ON "posts" ("created_by", "created_at");

CREATE INDEX "ix_posts_2" ON "posts" ("published_revision_id");

CREATE INDEX "ix_posts_3" ON "posts" ("deleted_by");

CREATE INDEX "ix_posts_4" ON "posts" ("published_revision_id", "id");

ALTER TABLE "tour_revisions" ADD CONSTRAINT "fk_tour_revisions_tour_id" FOREIGN KEY ("tour_id") REFERENCES "tours" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE "tour_revisions" ADD CONSTRAINT "fk_tour_revisions_slug_id_tour_id" FOREIGN KEY ("slug_id", "tour_id") REFERENCES "slug_registry" ("id", "tour_id") ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE "tour_revisions" ADD CONSTRAINT "fk_tour_revisions_created_by" FOREIGN KEY ("created_by") REFERENCES "users" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE "tour_revisions" ADD CONSTRAINT "fk_tour_revisions_submitted_by" FOREIGN KEY ("submitted_by") REFERENCES "users" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE "tour_revisions" ADD CONSTRAINT "fk_tour_revisions_reviewed_by" FOREIGN KEY ("reviewed_by") REFERENCES "users" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE "tour_revisions" ADD CONSTRAINT "fk_tour_revisions_facts_verified_by" FOREIGN KEY ("facts_verified_by") REFERENCES "users" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE "tour_revisions" ADD CONSTRAINT "fk_tour_revisions_cover_media_id" FOREIGN KEY ("cover_media_id") REFERENCES "media" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE "tour_revisions" ADD CONSTRAINT "fk_tour_revisions_social_media_id" FOREIGN KEY ("social_media_id") REFERENCES "media" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE "tour_revisions" ADD CONSTRAINT "fk_tour_revisions_source_generation_id" FOREIGN KEY ("source_generation_id") REFERENCES "ai_generations" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE "tour_revisions" ADD CONSTRAINT "fk_tour_revisions_category_id" FOREIGN KEY ("category_id") REFERENCES "tour_categories" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE "tour_revisions" ADD CONSTRAINT "fk_tour_revisions_price_confirmed_by" FOREIGN KEY ("price_confirmed_by") REFERENCES "users" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

CREATE INDEX "ix_tour_revisions_1" ON "tour_revisions" ("status", "submitted_at");

CREATE INDEX "ix_tour_revisions_2" ON "tour_revisions" ("category_id", "days");

CREATE INDEX "ix_tour_revisions_3" ON "tour_revisions" ("slug_id", "tour_id");

CREATE INDEX "ix_tour_revisions_4" ON "tour_revisions" ("created_by");

CREATE INDEX "ix_tour_revisions_5" ON "tour_revisions" ("submitted_by");

CREATE INDEX "ix_tour_revisions_6" ON "tour_revisions" ("reviewed_by");

CREATE INDEX "ix_tour_revisions_7" ON "tour_revisions" ("facts_verified_by");

CREATE INDEX "ix_tour_revisions_8" ON "tour_revisions" ("cover_media_id");

CREATE INDEX "ix_tour_revisions_9" ON "tour_revisions" ("social_media_id");

CREATE INDEX "ix_tour_revisions_10" ON "tour_revisions" ("source_generation_id");

CREATE INDEX "ix_tour_revisions_11" ON "tour_revisions" ("price_confirmed_by");

ALTER TABLE "tour_itinerary_days" ADD CONSTRAINT "fk_tour_itinerary_days_revision_id" FOREIGN KEY ("revision_id") REFERENCES "tour_revisions" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE "tour_activities" ADD CONSTRAINT "fk_tour_activities_day_id" FOREIGN KEY ("day_id") REFERENCES "tour_itinerary_days" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE "tour_destinations" ADD CONSTRAINT "fk_tour_destinations_revision_id" FOREIGN KEY ("revision_id") REFERENCES "tour_revisions" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE "tour_destinations" ADD CONSTRAINT "fk_tour_destinations_destination_id" FOREIGN KEY ("destination_id") REFERENCES "destinations" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

CREATE INDEX "ix_tour_destinations_1" ON "tour_destinations" ("destination_id");

ALTER TABLE "tour_media" ADD CONSTRAINT "fk_tour_media_revision_id" FOREIGN KEY ("revision_id") REFERENCES "tour_revisions" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE "tour_media" ADD CONSTRAINT "fk_tour_media_media_id" FOREIGN KEY ("media_id") REFERENCES "media" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

CREATE INDEX "ix_tour_media_1" ON "tour_media" ("media_id");

ALTER TABLE "journey_revisions" ADD CONSTRAINT "fk_journey_revisions_journey_id" FOREIGN KEY ("journey_id") REFERENCES "journeys" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE "journey_revisions" ADD CONSTRAINT "fk_journey_revisions_slug_id_journey_id" FOREIGN KEY ("slug_id", "journey_id") REFERENCES "slug_registry" ("id", "journey_id") ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE "journey_revisions" ADD CONSTRAINT "fk_journey_revisions_created_by" FOREIGN KEY ("created_by") REFERENCES "users" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE "journey_revisions" ADD CONSTRAINT "fk_journey_revisions_submitted_by" FOREIGN KEY ("submitted_by") REFERENCES "users" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE "journey_revisions" ADD CONSTRAINT "fk_journey_revisions_reviewed_by" FOREIGN KEY ("reviewed_by") REFERENCES "users" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE "journey_revisions" ADD CONSTRAINT "fk_journey_revisions_facts_verified_by" FOREIGN KEY ("facts_verified_by") REFERENCES "users" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE "journey_revisions" ADD CONSTRAINT "fk_journey_revisions_cover_media_id" FOREIGN KEY ("cover_media_id") REFERENCES "media" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE "journey_revisions" ADD CONSTRAINT "fk_journey_revisions_social_media_id" FOREIGN KEY ("social_media_id") REFERENCES "media" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE "journey_revisions" ADD CONSTRAINT "fk_journey_revisions_source_generation_id" FOREIGN KEY ("source_generation_id") REFERENCES "ai_generations" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE "journey_revisions" ADD CONSTRAINT "fk_journey_revisions_source_tour_id" FOREIGN KEY ("source_tour_id") REFERENCES "tours" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE "journey_revisions" ADD CONSTRAINT "fk_journey_revisions_source_tour_revision_id_source_tour_id" FOREIGN KEY ("source_tour_revision_id", "source_tour_id") REFERENCES "tour_revisions" ("id", "tour_id") ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE "journey_revisions" ADD CONSTRAINT "fk_journey_revisions_group_consent_id" FOREIGN KEY ("group_consent_id") REFERENCES "consent_records" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

CREATE INDEX "ix_journey_revisions_1" ON "journey_revisions" ("status", "submitted_at");

CREATE INDEX "ix_journey_revisions_2" ON "journey_revisions" ("source_tour_id");

CREATE INDEX "ix_journey_revisions_3" ON "journey_revisions" ("group_consent_id");

CREATE INDEX "ix_journey_revisions_4" ON "journey_revisions" ("slug_id", "journey_id");

CREATE INDEX "ix_journey_revisions_5" ON "journey_revisions" ("created_by");

CREATE INDEX "ix_journey_revisions_6" ON "journey_revisions" ("submitted_by");

CREATE INDEX "ix_journey_revisions_7" ON "journey_revisions" ("reviewed_by");

CREATE INDEX "ix_journey_revisions_8" ON "journey_revisions" ("facts_verified_by");

CREATE INDEX "ix_journey_revisions_9" ON "journey_revisions" ("cover_media_id");

CREATE INDEX "ix_journey_revisions_10" ON "journey_revisions" ("social_media_id");

CREATE INDEX "ix_journey_revisions_11" ON "journey_revisions" ("source_generation_id");

CREATE INDEX "ix_journey_revisions_12" ON "journey_revisions" ("source_tour_revision_id", "source_tour_id");

ALTER TABLE "journey_destinations" ADD CONSTRAINT "fk_journey_destinations_revision_id" FOREIGN KEY ("revision_id") REFERENCES "journey_revisions" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE "journey_destinations" ADD CONSTRAINT "fk_journey_destinations_destination_id" FOREIGN KEY ("destination_id") REFERENCES "destinations" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

CREATE INDEX "ix_journey_destinations_1" ON "journey_destinations" ("destination_id");

ALTER TABLE "journey_media" ADD CONSTRAINT "fk_journey_media_revision_id" FOREIGN KEY ("revision_id") REFERENCES "journey_revisions" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE "journey_media" ADD CONSTRAINT "fk_journey_media_media_id" FOREIGN KEY ("media_id") REFERENCES "media" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

CREATE INDEX "ix_journey_media_1" ON "journey_media" ("media_id");

ALTER TABLE "journey_testimonials" ADD CONSTRAINT "fk_journey_testimonials_revision_id" FOREIGN KEY ("revision_id") REFERENCES "journey_revisions" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE "journey_testimonials" ADD CONSTRAINT "fk_journey_testimonials_consent_id" FOREIGN KEY ("consent_id") REFERENCES "consent_records" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

CREATE INDEX "ix_journey_testimonials_1" ON "journey_testimonials" ("consent_id");

ALTER TABLE "post_revisions" ADD CONSTRAINT "fk_post_revisions_post_id" FOREIGN KEY ("post_id") REFERENCES "posts" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE "post_revisions" ADD CONSTRAINT "fk_post_revisions_slug_id_post_id" FOREIGN KEY ("slug_id", "post_id") REFERENCES "slug_registry" ("id", "post_id") ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE "post_revisions" ADD CONSTRAINT "fk_post_revisions_created_by" FOREIGN KEY ("created_by") REFERENCES "users" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE "post_revisions" ADD CONSTRAINT "fk_post_revisions_submitted_by" FOREIGN KEY ("submitted_by") REFERENCES "users" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE "post_revisions" ADD CONSTRAINT "fk_post_revisions_reviewed_by" FOREIGN KEY ("reviewed_by") REFERENCES "users" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE "post_revisions" ADD CONSTRAINT "fk_post_revisions_facts_verified_by" FOREIGN KEY ("facts_verified_by") REFERENCES "users" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE "post_revisions" ADD CONSTRAINT "fk_post_revisions_cover_media_id" FOREIGN KEY ("cover_media_id") REFERENCES "media" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE "post_revisions" ADD CONSTRAINT "fk_post_revisions_social_media_id" FOREIGN KEY ("social_media_id") REFERENCES "media" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE "post_revisions" ADD CONSTRAINT "fk_post_revisions_source_generation_id" FOREIGN KEY ("source_generation_id") REFERENCES "ai_generations" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE "post_revisions" ADD CONSTRAINT "fk_post_revisions_category_id" FOREIGN KEY ("category_id") REFERENCES "post_categories" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE "post_revisions" ADD CONSTRAINT "fk_post_revisions_source_marketing_asset_id" FOREIGN KEY ("source_marketing_asset_id") REFERENCES "marketing_assets" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

CREATE INDEX "ix_post_revisions_1" ON "post_revisions" ("status", "submitted_at");

CREATE INDEX "ix_post_revisions_2" ON "post_revisions" ("category_id");

CREATE INDEX "ix_post_revisions_3" ON "post_revisions" ("slug_id", "post_id");

CREATE INDEX "ix_post_revisions_4" ON "post_revisions" ("created_by");

CREATE INDEX "ix_post_revisions_5" ON "post_revisions" ("submitted_by");

CREATE INDEX "ix_post_revisions_6" ON "post_revisions" ("reviewed_by");

CREATE INDEX "ix_post_revisions_7" ON "post_revisions" ("facts_verified_by");

CREATE INDEX "ix_post_revisions_8" ON "post_revisions" ("cover_media_id");

CREATE INDEX "ix_post_revisions_9" ON "post_revisions" ("social_media_id");

CREATE INDEX "ix_post_revisions_10" ON "post_revisions" ("source_generation_id");

CREATE INDEX "ix_post_revisions_11" ON "post_revisions" ("source_marketing_asset_id");

ALTER TABLE "post_media" ADD CONSTRAINT "fk_post_media_revision_id" FOREIGN KEY ("revision_id") REFERENCES "post_revisions" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE "post_media" ADD CONSTRAINT "fk_post_media_media_id" FOREIGN KEY ("media_id") REFERENCES "media" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

CREATE INDEX "ix_post_media_1" ON "post_media" ("media_id");

ALTER TABLE "slug_registry" ADD CONSTRAINT "fk_slug_registry_tour_id" FOREIGN KEY ("tour_id") REFERENCES "tours" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE "slug_registry" ADD CONSTRAINT "fk_slug_registry_journey_id" FOREIGN KEY ("journey_id") REFERENCES "journeys" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE "slug_registry" ADD CONSTRAINT "fk_slug_registry_post_id" FOREIGN KEY ("post_id") REFERENCES "posts" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

CREATE INDEX "ix_slug_registry_1" ON "slug_registry" ("tour_id");

CREATE INDEX "ix_slug_registry_2" ON "slug_registry" ("journey_id");

CREATE INDEX "ix_slug_registry_3" ON "slug_registry" ("post_id");

ALTER TABLE "ai_prompt_templates" ADD CONSTRAINT "fk_ai_prompt_templates_created_by" FOREIGN KEY ("created_by") REFERENCES "users" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

CREATE INDEX "ix_ai_prompt_templates_1" ON "ai_prompt_templates" ("created_by");

ALTER TABLE "ai_settings" ADD CONSTRAINT "fk_ai_settings_updated_by" FOREIGN KEY ("updated_by") REFERENCES "users" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

CREATE INDEX "ix_ai_settings_1" ON "ai_settings" ("updated_by");

ALTER TABLE "ai_generations" ADD CONSTRAINT "fk_ai_generations_requested_by" FOREIGN KEY ("requested_by") REFERENCES "users" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE "ai_generations" ADD CONSTRAINT "fk_ai_generations_prompt_template_id" FOREIGN KEY ("prompt_template_id") REFERENCES "ai_prompt_templates" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE "ai_generations" ADD CONSTRAINT "fk_ai_generations_parent_generation_id" FOREIGN KEY ("parent_generation_id") REFERENCES "ai_generations" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE "ai_generations" ADD CONSTRAINT "fk_ai_generations_source_tour_revision_id" FOREIGN KEY ("source_tour_revision_id") REFERENCES "tour_revisions" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE "ai_generations" ADD CONSTRAINT "fk_ai_generations_source_journey_revision_id" FOREIGN KEY ("source_journey_revision_id") REFERENCES "journey_revisions" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE "ai_generations" ADD CONSTRAINT "fk_ai_generations_source_post_revision_id" FOREIGN KEY ("source_post_revision_id") REFERENCES "post_revisions" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

CREATE INDEX "ix_ai_generations_1" ON "ai_generations" ("requested_by", "created_at");

CREATE INDEX "ix_ai_generations_2" ON "ai_generations" ("kind", "status", "created_at");

CREATE INDEX "ix_ai_generations_3" ON "ai_generations" ("source_tour_revision_id");

CREATE INDEX "ix_ai_generations_4" ON "ai_generations" ("source_journey_revision_id");

CREATE INDEX "ix_ai_generations_5" ON "ai_generations" ("source_post_revision_id");

CREATE INDEX "ix_ai_generations_6" ON "ai_generations" ("prompt_template_id");

CREATE INDEX "ix_ai_generations_7" ON "ai_generations" ("parent_generation_id");

ALTER TABLE "ai_attempts" ADD CONSTRAINT "fk_ai_attempts_generation_id" FOREIGN KEY ("generation_id") REFERENCES "ai_generations" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE "ai_attempts" ADD CONSTRAINT "fk_ai_attempts_quota_bucket_id" FOREIGN KEY ("quota_bucket_id") REFERENCES "ai_quota_buckets" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

CREATE INDEX "ix_ai_attempts_1" ON "ai_attempts" ("quota_bucket_id");

ALTER TABLE "ai_applications" ADD CONSTRAINT "fk_ai_applications_generation_id" FOREIGN KEY ("generation_id") REFERENCES "ai_generations" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE "ai_applications" ADD CONSTRAINT "fk_ai_applications_accepted_by" FOREIGN KEY ("accepted_by") REFERENCES "users" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE "ai_applications" ADD CONSTRAINT "fk_ai_applications_tour_revision_id" FOREIGN KEY ("tour_revision_id") REFERENCES "tour_revisions" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE "ai_applications" ADD CONSTRAINT "fk_ai_applications_journey_revision_id" FOREIGN KEY ("journey_revision_id") REFERENCES "journey_revisions" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE "ai_applications" ADD CONSTRAINT "fk_ai_applications_post_revision_id" FOREIGN KEY ("post_revision_id") REFERENCES "post_revisions" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

CREATE INDEX "ix_ai_applications_1" ON "ai_applications" ("generation_id");

CREATE INDEX "ix_ai_applications_2" ON "ai_applications" ("tour_revision_id");

CREATE INDEX "ix_ai_applications_3" ON "ai_applications" ("journey_revision_id");

CREATE INDEX "ix_ai_applications_4" ON "ai_applications" ("post_revision_id");

CREATE INDEX "ix_ai_applications_5" ON "ai_applications" ("accepted_by");

ALTER TABLE "marketing_assets" ADD CONSTRAINT "fk_marketing_assets_source_tour_revision_id" FOREIGN KEY ("source_tour_revision_id") REFERENCES "tour_revisions" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE "marketing_assets" ADD CONSTRAINT "fk_marketing_assets_generation_id" FOREIGN KEY ("generation_id") REFERENCES "ai_generations" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE "marketing_assets" ADD CONSTRAINT "fk_marketing_assets_created_by" FOREIGN KEY ("created_by") REFERENCES "users" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE "marketing_assets" ADD CONSTRAINT "fk_marketing_assets_deleted_by" FOREIGN KEY ("deleted_by") REFERENCES "users" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

CREATE INDEX "ix_marketing_assets_1" ON "marketing_assets" ("created_by", "created_at");

CREATE INDEX "ix_marketing_assets_2" ON "marketing_assets" ("source_tour_revision_id");

CREATE INDEX "ix_marketing_assets_3" ON "marketing_assets" ("generation_id");

CREATE INDEX "ix_marketing_assets_4" ON "marketing_assets" ("deleted_by");

ALTER TABLE "privacy_notices" ADD CONSTRAINT "fk_privacy_notices_approved_by" FOREIGN KEY ("approved_by") REFERENCES "users" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

CREATE INDEX "ix_privacy_notices_1" ON "privacy_notices" ("approved_by");

ALTER TABLE "leads" ADD CONSTRAINT "fk_leads_privacy_notice_id" FOREIGN KEY ("privacy_notice_id") REFERENCES "privacy_notices" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE "leads" ADD CONSTRAINT "fk_leads_source_tour_id" FOREIGN KEY ("source_tour_id") REFERENCES "tours" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE "leads" ADD CONSTRAINT "fk_leads_source_tour_revision_id_source_tour_id" FOREIGN KEY ("source_tour_revision_id", "source_tour_id") REFERENCES "tour_revisions" ("id", "tour_id") ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE "leads" ADD CONSTRAINT "fk_leads_assigned_to" FOREIGN KEY ("assigned_to") REFERENCES "users" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

CREATE INDEX "ix_leads_1" ON "leads" ("status", "created_at");

CREATE INDEX "ix_leads_2" ON "leads" ("assigned_to", "created_at");

CREATE INDEX "ix_leads_3" ON "leads" ("source_tour_id");

CREATE INDEX "ix_leads_4" ON "leads" ("source_tour_revision_id");

CREATE INDEX "ix_leads_5" ON "leads" ("privacy_notice_id");

CREATE INDEX "ix_leads_6" ON "leads" ("source_tour_revision_id", "source_tour_id");

ALTER TABLE "lead_notes" ADD CONSTRAINT "fk_lead_notes_lead_id" FOREIGN KEY ("lead_id") REFERENCES "leads" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE "lead_notes" ADD CONSTRAINT "fk_lead_notes_author_id" FOREIGN KEY ("author_id") REFERENCES "users" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

CREATE INDEX "ix_lead_notes_1" ON "lead_notes" ("lead_id", "created_at");

CREATE INDEX "ix_lead_notes_2" ON "lead_notes" ("author_id");

ALTER TABLE "lead_events" ADD CONSTRAINT "fk_lead_events_lead_id" FOREIGN KEY ("lead_id") REFERENCES "leads" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE "lead_events" ADD CONSTRAINT "fk_lead_events_actor_id" FOREIGN KEY ("actor_id") REFERENCES "users" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

CREATE INDEX "ix_lead_events_1" ON "lead_events" ("lead_id", "created_at");

CREATE INDEX "ix_lead_events_2" ON "lead_events" ("actor_id");

ALTER TABLE "site_settings" ADD CONSTRAINT "fk_site_settings_logo_media_id" FOREIGN KEY ("logo_media_id") REFERENCES "media" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE "site_settings" ADD CONSTRAINT "fk_site_settings_approved_by" FOREIGN KEY ("approved_by") REFERENCES "users" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE "site_settings" ADD CONSTRAINT "fk_site_settings_updated_by" FOREIGN KEY ("updated_by") REFERENCES "users" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

CREATE INDEX "ix_site_settings_1" ON "site_settings" ("logo_media_id");

CREATE INDEX "ix_site_settings_2" ON "site_settings" ("approved_by");

CREATE INDEX "ix_site_settings_3" ON "site_settings" ("updated_by");

ALTER TABLE "audit_logs" ADD CONSTRAINT "fk_audit_logs_actor_id" FOREIGN KEY ("actor_id") REFERENCES "users" ("id") ON DELETE RESTRICT ON UPDATE RESTRICT;

CREATE INDEX "ix_audit_logs_1" ON "audit_logs" ("entity_type", "entity_id", "created_at");

CREATE INDEX "ix_audit_logs_2" ON "audit_logs" ("actor_id", "created_at");

CREATE INDEX "ix_audit_logs_3" ON "audit_logs" ("request_id");

CREATE INDEX "ix_idempotency_records_1" ON "idempotency_records" ("expires_at");

CREATE INDEX "ix_outbox_events_1" ON "outbox_events" ("status", "available_at");

COMMIT;