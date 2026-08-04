-- Jobfolio initial schema
-- Creates the core tables: jobs, documents, reminders
-- All tables use RLS so users can only access their own data.

-- ============================================================
-- CUSTOM TYPES
-- ============================================================

-- Job application status — matches the JobStatus enum in Dart.
CREATE TYPE job_status AS ENUM (
  'saved',
  'applied',
  'interviewing',
  'offer',
  'rejected',
  'ghosted'
);

-- Document type — matches the DocumentType enum in Dart.
CREATE TYPE document_type AS ENUM (
  'resume',
  'cover_letter',
  'other'
);


-- ============================================================
-- HELPER: auto-update updated_at on row changes
-- ============================================================

CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
  NEW.updated_at = now();
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;


-- ============================================================
-- JOBS TABLE
-- ============================================================

CREATE TABLE jobs (
  id          UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id     UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  title       TEXT NOT NULL,
  company     TEXT NOT NULL,
  url         TEXT,
  location    TEXT,
  salary_range TEXT,
  status      job_status NOT NULL DEFAULT 'saved',
  applied_date TIMESTAMPTZ,
  deadline    TIMESTAMPTZ,
  notes       TEXT,
  resume_id   UUID,
  cover_letter_id UUID,
  contact_name TEXT,
  contact_email TEXT,
  created_at  TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at  TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- Index on user_id — every query filters by the current user
CREATE INDEX idx_jobs_user_id ON jobs(user_id);

-- Index on status — Kanban board groups by status
CREATE INDEX idx_jobs_status ON jobs(status);

-- Index on created_at — default sort order
CREATE INDEX idx_jobs_created_at ON jobs(created_at DESC);

-- Auto-update updated_at timestamp
CREATE TRIGGER jobs_updated_at
  BEFORE UPDATE ON jobs
  FOR EACH ROW
  EXECUTE FUNCTION update_updated_at_column();

-- RLS: users can only see and modify their own jobs
ALTER TABLE jobs ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users can view their own jobs"
  ON jobs FOR SELECT
  USING (auth.uid() = user_id);

CREATE POLICY "Users can insert their own jobs"
  ON jobs FOR INSERT
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can update their own jobs"
  ON jobs FOR UPDATE
  USING (auth.uid() = user_id);

CREATE POLICY "Users can delete their own jobs"
  ON jobs FOR DELETE
  USING (auth.uid() = user_id);


-- ============================================================
-- DOCUMENTS TABLE
-- ============================================================

CREATE TABLE documents (
  id          UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id     UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  name        TEXT NOT NULL,
  type        document_type NOT NULL DEFAULT 'resume',
  file_path   TEXT NOT NULL,
  created_at  TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE INDEX idx_documents_user_id ON documents(user_id);

-- RLS: users can only access their own documents
ALTER TABLE documents ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users can view their own documents"
  ON documents FOR SELECT
  USING (auth.uid() = user_id);

CREATE POLICY "Users can insert their own documents"
  ON documents FOR INSERT
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can update their own documents"
  ON documents FOR UPDATE
  USING (auth.uid() = user_id);

CREATE POLICY "Users can delete their own documents"
  ON documents FOR DELETE
  USING (auth.uid() = user_id);


-- ============================================================
-- Add foreign keys from jobs to documents
-- (done after documents table exists)
-- ============================================================

ALTER TABLE jobs
  ADD CONSTRAINT fk_jobs_resume
  FOREIGN KEY (resume_id) REFERENCES documents(id) ON DELETE SET NULL;

ALTER TABLE jobs
  ADD CONSTRAINT fk_jobs_cover_letter
  FOREIGN KEY (cover_letter_id) REFERENCES documents(id) ON DELETE SET NULL;


-- ============================================================
-- REMINDERS TABLE
-- ============================================================

CREATE TABLE reminders (
  id           UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id      UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  job_id       UUID NOT NULL REFERENCES jobs(id) ON DELETE CASCADE,
  remind_at    TIMESTAMPTZ NOT NULL,
  message      TEXT NOT NULL,
  is_completed BOOLEAN NOT NULL DEFAULT false,
  created_at   TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at   TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE INDEX idx_reminders_user_id ON reminders(user_id);
CREATE INDEX idx_reminders_job_id ON reminders(job_id);
CREATE INDEX idx_reminders_created_at ON reminders(created_at DESC);

-- Auto-update updated_at timestamp
CREATE TRIGGER reminders_updated_at
  BEFORE UPDATE ON reminders
  FOR EACH ROW
  EXECUTE FUNCTION update_updated_at_column();

-- RLS: users can only access their own reminders
ALTER TABLE reminders ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users can view their own reminders"
  ON reminders FOR SELECT
  USING (auth.uid() = user_id);

CREATE POLICY "Users can insert their own reminders"
  ON reminders FOR INSERT
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can update their own reminders"
  ON reminders FOR UPDATE
  USING (auth.uid() = user_id);

CREATE POLICY "Users can delete their own reminders"
  ON reminders FOR DELETE
  USING (auth.uid() = user_id);
