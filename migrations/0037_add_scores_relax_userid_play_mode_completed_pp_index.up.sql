-- Add a composite index for a player's best scores in one mode, ordered by pp.
-- Score submission recalculates a player's pp from:
--   WHERE userid = ? AND play_mode = ? AND completed = 3 ORDER BY pp DESC LIMIT 100
-- With this index MySQL reads that player's best scores in pp order and stops
-- after the rows it needs, instead of walking the pp index over every player's scores.
-- ALGORITHM=INPLACE, LOCK=NONE keeps the table writable while the index builds, and
-- makes the statement fail at once rather than lock the table if that weren't possible.
-- One ALTER per migration: when it fails, the migration has changed nothing.

ALTER TABLE scores_relax
    ADD INDEX scores_relax_idx_userid_play_mode_completed_pp (userid, play_mode, completed, pp),
    ALGORITHM=INPLACE, LOCK=NONE;
