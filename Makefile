add-env:
	export $(cat configs/.env | xargs)
sqlc:
	sqlc generate -f sqlc/sqlc.yaml
docker:
	docker compose -f ${PWD}/docker/docker-compose.yml up -d
go:
	go run cmd/server/main.go 

.PHONY: add-env sqlc docker