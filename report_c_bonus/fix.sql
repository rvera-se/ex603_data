-- The fix is to remove the previous index by creating a new one that includes track_id
DROP INDEX IF EXISTS idx_plays_user_id_played_at;

CREATE INDEX idx_plays_user_id_played_at
ON plays (user_id, played_at DESC)
INCLUDE (track_id);

ANALYZE plays;

-- After new index. The query remains the same.
EXPLAIN (ANALYZE, BUFFERS)
SELECT p.played_at, s.title
FROM   plays p
JOIN   songs s ON s.song_id = p.track_id
WHERE  p.user_id = 1
ORDER  BY p.played_at DESC
LIMIT  50;
