-- Pipes and cloud sync were removed. SQLite refuses to drop an indexed column,
-- including one named only in a partial index's WHERE, so the indexes go first.

DROP INDEX IF EXISTS idx_frames_sync_id;
DROP INDEX IF EXISTS idx_frames_cloud_blob_id;
DROP INDEX IF EXISTS idx_video_chunks_cloud_blob_id;
DROP INDEX IF EXISTS idx_ocr_text_sync_id;
DROP INDEX IF EXISTS idx_ui_events_sync_id;
DROP INDEX IF EXISTS idx_ui_events_synced_at;
DROP INDEX IF EXISTS idx_ui_events_unsynced;

ALTER TABLE frames DROP COLUMN sync_id;
ALTER TABLE frames DROP COLUMN machine_id;
ALTER TABLE frames DROP COLUMN synced_at;
ALTER TABLE frames DROP COLUMN cloud_blob_id;

ALTER TABLE video_chunks DROP COLUMN sync_id;
ALTER TABLE video_chunks DROP COLUMN machine_id;
ALTER TABLE video_chunks DROP COLUMN synced_at;
ALTER TABLE video_chunks DROP COLUMN cloud_blob_id;

ALTER TABLE ocr_text DROP COLUMN sync_id;
ALTER TABLE ocr_text DROP COLUMN synced_at;

ALTER TABLE ui_events DROP COLUMN sync_id;
ALTER TABLE ui_events DROP COLUMN machine_id;
ALTER TABLE ui_events DROP COLUMN synced_at;

DROP TABLE IF EXISTS pipe_executions;
DROP TABLE IF EXISTS pipe_scheduler_state;
