FROM golang:1.25.4-alpine
WORKDIR /app
COPY . .
RUN go build -o auth-service .
CMD ["./auth-service"]
