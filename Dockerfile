# FROM golang

# WORKDIR /app

# COPY . .

# RUN go build -o app

# EXPOSE 8080

# CMD [ "./app" ]

FROM golang as builder

WORKDIR /app

COPY . .

RUN CGO_ENABLED=0 GOOS=linux go build -o app

FROM golang:1.24 AS tester

WORKDIR /app

COPY go.mod go.sum ./
RUN go mod download

COPY . .

# RUN TESTS (THIS FAILS BUILD IF TESTS FAIL)
RUN go test ./...


FROM scratch

WORKDIR /app

COPY --from=builder /app/app .

EXPOSE 8080

CMD ["./app"]