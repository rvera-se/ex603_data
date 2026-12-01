-- Report A. The composite index on (user_id, played_at) 
-- allows PostgreSQL to quickly locate one listener’s plays within a specific date range,
-- reducing unnecessary table scans and cutting execution time
CREATE INDEX idx_plays_user_id_played_at
ON plays (user_id, played_at);
ANALYZE plays;

EXPLAIN (ANALYZE, BUFFERS)
SELECT
    s.song_id,
    s.title,
    COUNT(*) AS play_count
FROM plays p
JOIN songs s
    ON s.song_id = p.track_id
WHERE p.user_id = 1
  AND p.played_at >= '2025-01-01'
  AND p.played_at < '2026-01-01'
GROUP BY s.song_id, s.title
ORDER BY play_count DESC, s.song_id ASC
LIMIT 20;
