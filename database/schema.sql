-- FlutterCraft SQLite Schema & Parameterized Queries
-- @db fluttercraft.db | v1

CREATE TABLE IF NOT EXISTS tasks (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  title TEXT NOT NULL,
  status TEXT NOT NULL DEFAULT open,
  updated_at TEXT
);

-- ===== READY-MADE & CUSTOM QUERIES =====

-- @query getAllTasks | tasks | SELECT | Fetch all cached tasks
SELECT * FROM tasks ORDER BY id DESC;
