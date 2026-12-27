-- Icons that clan owners uploaded on the website. The latest one of a clan is its clans.icon, unless staff changed that
-- since.
CREATE TABLE clan_icon_uploads (
    id INT NOT NULL AUTO_INCREMENT,
    clan_id INT NOT NULL,
    -- The clan's owner at the time
    uploaded_by_user_id INT NOT NULL,
    -- In UTC
    uploaded_at DATETIME NOT NULL DEFAULT (UTC_TIMESTAMP()),
    PRIMARY KEY (id),
    KEY clan_icon_uploads_idx_clan_id (clan_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
