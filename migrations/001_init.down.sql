-- +migrate Down

DROP INDEX IF EXISTS subscriptions_service_user_idx;
DROP TABLE IF EXISTS subscriptions;