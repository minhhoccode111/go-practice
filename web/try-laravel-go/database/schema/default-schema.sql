CREATE TABLE IF NOT EXISTS "migrations"(
  "id" integer primary key autoincrement not null,
  "migration" varchar not null,
  "batch" integer not null
);
CREATE TABLE IF NOT EXISTS "users"(
  "id" integer primary key autoincrement not null,
  "name" varchar not null,
  "email" varchar not null,
  "email_verified_at" datetime null,
  "password" varchar not null,
  "remember_token" varchar null,
  "created_at" datetime null,
  "updated_at" datetime null
);
CREATE UNIQUE INDEX "users_email_unique" on "users"("email");
CREATE TABLE IF NOT EXISTS "sessions"(
  "id" varchar not null,
  "user_id" integer null,
  "ip_address" varchar null,
  "user_agent" text null,
  "payload" text not null,
  "last_activity" datetime not null,
  primary key("id")
);
CREATE INDEX "sessions_user_id_index" on "sessions"("user_id");
CREATE INDEX "sessions_last_activity_index" on "sessions"("last_activity");
CREATE TABLE IF NOT EXISTS "cache"(
  "key" varchar not null,
  "value" text not null,
  "expiration" datetime not null,
  primary key("key")
);
CREATE INDEX "cache_expiration_index" on "cache"("expiration");
CREATE TABLE IF NOT EXISTS "cache_locks"(
  "key" varchar not null,
  "owner" varchar not null,
  "expiration" datetime not null,
  primary key("key")
);
CREATE INDEX "cache_locks_expiration_index" on "cache_locks"("expiration");
CREATE TABLE IF NOT EXISTS "jobs"(
  "id" integer primary key autoincrement not null,
  "queue" varchar not null,
  "payload" text not null,
  "attempts" integer not null default '0',
  "reserved_at" datetime null,
  "available_at" datetime not null,
  "created_at" datetime not null
);
CREATE INDEX "jobs_queue_id_index" on "jobs"("queue", "id");
CREATE TABLE IF NOT EXISTS "failed_jobs"(
  "id" integer primary key autoincrement not null,
  "job_id" varchar not null,
  "connection" varchar not null,
  "queue" varchar not null,
  "payload" text not null,
  "error" text not null,
  "failed_at" datetime not null
);
CREATE INDEX "failed_jobs_connection_queue_failed_at_index" on "failed_jobs"(
  "connection",
  "queue",
  "failed_at"
);
CREATE UNIQUE INDEX "failed_jobs_job_id_unique" on "failed_jobs"("job_id");
CREATE TABLE IF NOT EXISTS "job_batches"(
  "id" varchar not null,
  "name" varchar null,
  "total_jobs" integer not null,
  "pending_jobs" integer not null,
  "failed_jobs" integer not null,
  "options" text not null,
  "created_at" datetime not null,
  "cancelled_at" datetime null,
  "finished_at" datetime null,
  primary key("id")
);
CREATE TABLE IF NOT EXISTS "job_batch_jobs"(
  "batch_id" varchar not null,
  "job_id" varchar not null,
  "status" varchar not null,
  primary key("batch_id", "job_id")
);

INSERT INTO migrations VALUES(1,'0001_01_01_000000_create_users_table',1);
INSERT INTO migrations VALUES(2,'0001_01_01_000001_create_cache_table',1);
INSERT INTO migrations VALUES(3,'0001_01_01_000002_create_jobs_table',1);
