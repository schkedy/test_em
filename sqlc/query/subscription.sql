-- name: CreateSubscription :one
INSERT INTO subscriptions (
  service_name,
  price,  
  start_date,
  end_date,
  user_id
) VALUES (
  $1, $2, $3, $4, $5
) RETURNING *;

-- name: GetSubscription :one
SELECT * FROM subscriptions
WHERE id = $1 LIMIT 1
FOR NO KEY UPDATE;

-- name: GetListSubscriptions :many
SELECT * FROM subscriptions
ORDER BY id
OFFSET $1
LIMIT $2
FOR UPDATE;

-- name: GetTotalSubscriptionCostByUserService :one
SELECT COALESCE(SUM(price), 0) AS total_cost
FROM subscriptions
WHERE start_date >= sqlc.arg(start_date)::date
AND end_date <= sqlc.arg(end_date)::date
AND (sqlc.arg(service_name)::text IS NULL OR lower(service_name) = lower(sqlc.arg(service_name)))
  AND (sqlc.arg(user_id)::uuid IS NULL OR user_id = sqlc.arg(user_id));


-- name: GetTotalSubscriptionCostByUser :one
SELECT COALESCE(SUM(price), 0) AS total_cost
FROM subscriptions
WHERE start_date >= sqlc.arg(start_date)::date
AND end_date   <= sqlc.arg(end_date)::date
  AND (sqlc.arg(user_id)::uuid IS NULL OR user_id = sqlc.arg(user_id));


-- name: GetTotalSubscriptionCostByService :one
SELECT COALESCE(SUM(price), 0) AS total_cost
FROM subscriptions
WHERE start_date >= sqlc.arg(start_date)::date
AND end_date   <= sqlc.arg(end_date)::date
AND (sqlc.arg(service_name)::text IS NULL OR lower(service_name) = lower(sqlc.arg(service_name)));

-- name: GetListSubscriptionOrderedByUserid :many
SELECT * FROM subscriptions
WHERE user_id = $1
ORDER BY id
LIMIT $2
OFFSET $3
FOR UPDATE;

-- name: GetListSubscriptionOrderedByServiceName :many
SELECT * FROM subscriptions
WHERE service_name = $1
ORDER BY id
LIMIT $2
OFFSET $3
FOR UPDATE;

-- name: UpdateSubscription :one
UPDATE subscriptions
SET 
    service_name = $2,
    price = $3,
    start_date = $4,
    end_date = $5,
    user_id = $6
WHERE id = $1
RETURNING id, service_name, price, start_date, end_date, user_id;



-- name: DeleteSubscription :execresult
DELETE FROM subscriptions
WHERE id = $1;

