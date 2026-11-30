FROM golang:1.25-alpine AS builder
WORKDIR /src
COPY go.mod ./
COPY main.go ./
RUN CGO_ENABLED=0 go build -trimpath -ldflags="-s -w" -o /hello .

FROM scratch
COPY --from=builder /hello /hello
USER 65532:65532
EXPOSE 8080
ENTRYPOINT ["/hello"]
