-- +goose Up
-- SQL in section 'Up' is executed when this migration is applied.

ALTER TABLE users
    ADD COLUMN deleted_at TIMESTAMP NULL;

-- Optionally, create an index to speed up queries that filter by deleted_at
CREATE INDEX idx_users_deleted_at ON users(deleted_at);

-- +goose Down
-- SQL in section 'Down' is executed when this migration is rolled back.

DROP INDEX IF EXISTS idx_users_deleted_at;

ALTER TABLE users
    DROP COLUMN deleted_at;
