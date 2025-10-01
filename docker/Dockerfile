# Builds stage
FROM golang:alpine3.22 AS builder
WORKDIR /app
#COPY source dest
COPY go.mod go.sum ./
RUN go mod download
COPY . .
RUN go build -o main ./cmd/server/main.go

FROM alpine:latest
WORKDIR /app

# бинарь
COPY --from=builder /app/main .

RUN mkdir -p ./configs
COPY --from=builder /app/configs/app.env ./configs/app.env



EXPOSE 8080
CMD ["/app/main"]

# FROM golang:1.19 AS build
# WORKDIR /go/src
# COPY go ./go
# COPY main.go .
# COPY go.sum .
# COPY go.mod .

# ENV CGO_ENABLED=0

# RUN go build -o openapi .

# FROM scratch AS runtime
# ENV GIN_MODE=release
# COPY --from=build /go/src/openapi ./
# EXPOSE 8080/tcp
# ENTRYPOINT ["./openapi"]
