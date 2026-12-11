-- Profile sync: the to-do checklist, the live checks and their results, and the profile facts every surface must share.
-- Lives in the resume-pipeline D1 database (the account is at the free-plan limit of 10 databases). New tables only.
CREATE TABLE IF NOT EXISTS profile_surfaces (
  id TEXT PRIMARY KEY,            -- github, cloudflare, site, linkedin, cv, projects, decisions
  name TEXT NOT NULL,
  url TEXT,
  check_mode TEXT NOT NULL CHECK (check_mode IN ('live', 'manual', 'mixed'))
);
CREATE TABLE IF NOT EXISTS profile_items (
  id TEXT PRIMARY KEY,            -- G1 ... matches the checklist doc and profile_checks.json
  surface_id TEXT NOT NULL REFERENCES profile_surfaces(id),
  title TEXT NOT NULL,
  owner TEXT NOT NULL CHECK (owner IN ('iulian', 'claude', 'decision')),
  claude_can_do INTEGER NOT NULL DEFAULT 0,   -- 1 = Claude can do it after one "yes"
  depends_on TEXT,                -- comma-separated item ids
  done_when TEXT NOT NULL,
  status TEXT NOT NULL DEFAULT 'todo' CHECK (status IN ('todo', 'reported_done', 'verified', 'red_after_done', 'not_needed')),
  status_note TEXT,
  updated_at TEXT NOT NULL DEFAULT (datetime('now'))
);
CREATE TABLE IF NOT EXISTS profile_checks (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  item_id TEXT NOT NULL REFERENCES profile_items(id),
  title TEXT NOT NULL,
  type TEXT NOT NULL,             -- repo_public, repo_hidden, gh_user, gh_pins, repo_about, url, pdf, redirect, url_gone, same, manual
  spec_json TEXT NOT NULL,        -- the entry from checks/profile_checks.json
  UNIQUE (item_id, title)
);
CREATE TABLE IF NOT EXISTS profile_check_runs (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  ran_at TEXT NOT NULL,
  source TEXT NOT NULL,           -- github-actions run id or 'manual'
  run_url TEXT,
  green INTEGER NOT NULL, red INTEGER NOT NULL, manual INTEGER NOT NULL
);
CREATE TABLE IF NOT EXISTS profile_check_results (
  run_id INTEGER NOT NULL REFERENCES profile_check_runs(id),
  check_id INTEGER NOT NULL REFERENCES profile_checks(id),
  ok INTEGER,                     -- 1 green, 0 red, NULL manual
  note TEXT,
  PRIMARY KEY (run_id, check_id)
);
CREATE INDEX IF NOT EXISTS idx_profile_results_check ON profile_check_results (check_id, run_id);
CREATE TABLE IF NOT EXISTS profile_facts (
  key TEXT PRIMARY KEY,           -- name, email_cv, linkedin_url, bsc_title, dutch_level, ...
  value TEXT,
  status TEXT NOT NULL CHECK (status IN ('decided', 'open')),
  item_id TEXT REFERENCES profile_items(id),
  source TEXT,                    -- where the value is decided (cv-system master, Iulian's message)
  note TEXT,
  updated_at TEXT NOT NULL DEFAULT (datetime('now'))
);
