# 1️⃣ Build stage
FROM golang:1.24.3-alpine AS builder

WORKDIR /app

COPY go.mod ./
RUN go mod download

COPY . .
RUN CGO_ENABLED=0 GOOS=linux GOARCH=amd64 go build -o ascii-art-web

# 2️⃣ Runtime stage (small image)
FROM alpine:latest

LABEL maintainer="sathuku"
LABEL project="ascii-art-web-dockerize"
LABEL version="1.0"

WORKDIR /app

COPY --from=builder /app/ascii-art-web ./
COPY --from=builder /app/banner ./banner

COPY --from=builder /app/templates ./templates

EXPOSE 8080

CMD ["./ascii-art-web"]
