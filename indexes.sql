-- Indexes Kept:

-- Index for Report B
-- Reasoning: Allows PostgreSQL to efficiently filter plays by date ranges, such as retrieving all plays from December 2025.
CREATE INDEX idx_plays_played_at
ON plays (played_at);

-- Index for Reports A and C
-- Reasoning: Supports filtering by listener and date for Report A while enabling an Index Only Scan for Report C by including all required plays columns.
CREATE INDEX idx_plays_user_id_played_at
ON plays (user_id, played_at DESC)
INCLUDE (track_id);
