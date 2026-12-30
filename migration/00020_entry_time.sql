-- +goose Up
-- +goose StatementBegin
-- When on its day an entry happened, as HH:MM where the person was. Empty when nobody said.
ALTER TABLE transactions ADD COLUMN IF NOT EXISTS entry_time TEXT NOT NULL DEFAULT '' CHECK (entry_time ~ '^(([01][0-9]|2[0-3]):[0-5][0-9])?$');
-- +goose StatementEnd

-- +goose Down
-- +goose StatementBegin
ALTER TABLE transactions DROP COLUMN IF EXISTS entry_time;
-- +goose StatementEnd
