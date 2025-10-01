-- +migrate Down
DELETE FROM subscriptions
WHERE service_name IN ('Yandex Music', 'Spotify', 'Netflix', 'Apple Music', 'YouTube Premium');
