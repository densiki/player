CREATE TABLE listening_history (
  id INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  user_id INT UNSIGNED NOT NULL,
  track_id INT UNSIGNED NOT NULL,
  listened_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_history_user
    FOREIGN KEY (user_id) REFERENCES users(id)
    ON DELETE CASCADE,
  CONSTRAINT fk_history_track
    FOREIGN KEY (track_id) REFERENCES tracks(id)
    ON DELETE CASCADE,
  INDEX idx_history_user_time (user_id, listened_at)
) ENGINE=InnoDB;
