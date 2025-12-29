FROM golang:1.21-alpine AS builder

WORKDIR /app

COPY go.mod ./
# COPY go.sum ./ # No dependencies yet

COPY *.go ./

RUN go build -o json-shake main.go

FROM alpine:latest

WORKDIR /app

# Install ca-certificates for HTTPS
RUN apk --no-cache add ca-certificates

COPY --from=builder /app/json-shake .

# Create Downloads directory to match the code's expectation
# The code uses os.UserHomeDir()/Downloads
# For root in alpine, this is /root/Downloads
RUN mkdir -p /root/Downloads

ENTRYPOINT ["./json-shake"]
