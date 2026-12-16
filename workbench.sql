-- Flag stale departure boards
-- Run each statement separately in a fresh development database.

CREATE TABLE unishop.boards (id TEXT PRIMARY KEY, updated_min BIGINT, budget BIGINT);

INSERT INTO unishop.boards VALUES ('Town', 53, 5), ('Harbour', 57, 5), ('City', 48, 15);

SELECT id, 60 - updated_min AS age
FROM unishop.boards
ORDER BY id;

SELECT id
FROM unishop.boards
WHERE 60 - updated_min > budget;
