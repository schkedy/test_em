CREATE TABLE "subscriptions" (
  "id" integer PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
  "service_name" varchar NOT NULL,
  "price" integer NOT NULL,
  "start_date" date NOT NULL,
  "end_date" date NOT NULL,
  "user_id" uuid NOT NULL
);

CREATE UNIQUE INDEX IF NOT EXISTS subscriptions_service_user_idx
    ON subscriptions (service_name, user_id);