FROM golang:1.22-alpine AS builder

WORKDIR /app

COPY go.mod go.sum /

RUN go mod download

COPY . .

RUN CGO_ENABLED=0 go build -o /server .

FROM alpine:3.20

RUN adduser -D newuser
USER newuser

COPY --from=builder /server .

CMD ["/server"]