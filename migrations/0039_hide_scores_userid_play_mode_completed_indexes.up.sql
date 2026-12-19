-- Hide the (userid, play_mode, completed) indexes from the query planner.
-- The (userid, play_mode, completed, pp) indexes from 0036-0038 start with the same columns,
-- so they serve every query these did. An invisible index is still maintained on writes,
-- so making it VISIBLE again restores the previous query plans at once.

ALTER TABLE scores ALTER INDEX scores_idx_userid_play_mode_completed INVISIBLE;
ALTER TABLE scores_relax ALTER INDEX scores_relax_idx_userid_play_mode_completed INVISIBLE;
ALTER TABLE scores_ap ALTER INDEX scores_ap_idx_userid_play_mode_completed INVISIBLE;
