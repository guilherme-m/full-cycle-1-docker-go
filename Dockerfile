FROM golang AS builder

WORKDIR /app

COPY app/ .

RUN go mod init full-cycle && \
    CGO_ENABLED=0 GOOS=linux GOARCH=amd64 \
    go build -trimpath -ldflags="-s -w" -buildvcs=false -o app .

FROM scratch

WORKDIR /app

COPY --chown=nonroot:nonroot --from=builder /app/app /app/

ENTRYPOINT ["./app"]