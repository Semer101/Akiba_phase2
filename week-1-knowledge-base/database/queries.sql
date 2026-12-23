
-- 1. Count the documents created by each user.
SELECT
    u.id,
    u.username,
    u.full_name,
    COUNT(d.id) AS total_documents
FROM users u
LEFT JOIN documents d
    ON u.id = d.user_id
    AND d.deleted_at IS NULL
GROUP BY u.id, u.username, u.full_name
ORDER BY total_documents DESC;


-- 2. Count documents belonging to each category.
SELECT
    c.name AS category,
    COUNT(d.id) AS total_documents
FROM categories c
LEFT JOIN documents d
    ON c.id = d.category_id
    AND d.deleted_at IS NULL
GROUP BY c.id, c.name
ORDER BY total_documents DESC;


-- 3. Identify the most frequently used tags.
SELECT
    t.name AS tag,
    COUNT(dt.document_id) AS usage_count
FROM tags t
LEFT JOIN document_tags dt
    ON t.id = dt.tag_id
LEFT JOIN documents d
    ON dt.document_id = d.id
    AND d.deleted_at IS NULL
GROUP BY t.id, t.name
ORDER BY usage_count DESC, t.name;


-- 4. Find users who have created more than three documents.
SELECT
    u.username,
    u.full_name,
    COUNT(d.id) AS total_documents
FROM users u
JOIN documents d
    ON u.id = d.user_id
WHERE d.deleted_at IS NULL
GROUP BY u.id, u.username, u.full_name
HAVING COUNT(d.id) > 3
ORDER BY total_documents DESC;


-- 5. Analyze document distribution and average title length
-- for each author and category combination.
SELECT
    u.username,
    c.name AS category,
    COUNT(d.id) AS total_documents,
    ROUND(AVG(LENGTH(d.title)), 2) AS avg_title_length
FROM users u
JOIN documents d
    ON u.id = d.user_id
JOIN categories c
    ON d.category_id = c.id
WHERE d.deleted_at IS NULL
GROUP BY u.id, u.username, c.id, c.name
ORDER BY total_documents DESC;
