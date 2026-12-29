-- Who uploaded each clan icon on the website, and when. The image itself isn't kept here: each upload replaces the
-- clan's file, and clans.icon links to the latest one, unless staff changed it since.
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
