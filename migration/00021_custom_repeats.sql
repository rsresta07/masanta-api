-- +goose Up
-- +goose StatementBegin
-- A rule with frequency 'custom' is due every so many days, weeks, months or years, counted from a day of its own.
-- For every other frequency these stay empty.
ALTER TABLE recurring_items ADD COLUMN IF NOT EXISTS every INT NOT NULL DEFAULT 0;
ALTER TABLE recurring_items ADD COLUMN IF NOT EXISTS unit TEXT NOT NULL DEFAULT '' CHECK (unit IN ('', 'day', 'week', 'month', 'year'));
ALTER TABLE recurring_items ADD COLUMN IF NOT EXISTS starts_on TEXT NOT NULL DEFAULT '' CHECK (starts_on ~ '^([0-9]{4}-[0-9]{2}-[0-9]{2})?$');
-- +goose StatementEnd

-- +goose Down
-- +goose StatementBegin
ALTER TABLE recurring_items DROP COLUMN IF EXISTS starts_on;
ALTER TABLE recurring_items DROP COLUMN IF EXISTS unit;
ALTER TABLE recurring_items DROP COLUMN IF EXISTS every;
-- +goose StatementEnd
