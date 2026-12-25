-- FlutterCraft SQLite Schema & Parameterized Queries
-- @db inventory_local.db | v1

CREATE TABLE IF NOT EXISTS inventory (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  title TEXT NOT NULL,
  status TEXT NOT NULL DEFAULT 'pending',
  priority INTEGER DEFAULT 1,
  created_at TEXT
);

CREATE TABLE IF NOT EXISTS users (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  full_name TEXT NOT NULL,
  email TEXT NOT NULL UNIQUE,
  role TEXT DEFAULT 'member'
);

-- ===== READY-MADE & CUSTOM QUERIES =====

-- @query getAll_inventory | inventory | SELECT | Bütün sətirləri gətir
SELECT * FROM inventory ORDER BY id DESC;

-- @query getById_inventory | inventory | SELECT_BY_ID | ID-yə görə tək sətir tap
SELECT * FROM inventory WHERE id = ? LIMIT 1;

-- @query insert_inventory | inventory | INSERT | Yeni sətir əlavə et
INSERT INTO inventory (title, status, priority, created_at) VALUES (?, ?, ?, ?);

-- @query update_inventory | inventory | UPDATE | Mövcud sətri yenilə
UPDATE inventory SET status = ?, priority = ? WHERE id = ?;

-- @query delete_inventory | inventory | DELETE | ID-yə görə sətri sil
DELETE FROM inventory WHERE id = ?;

-- @query search_inventory | inventory | SEARCH | Başlıq üzrə axtarış
SELECT * FROM inventory WHERE title LIKE ? ORDER BY id DESC;

-- @query count_inventory | inventory | COUNT | Ümumi sətir sayı
SELECT COUNT(*) AS total FROM inventory;
