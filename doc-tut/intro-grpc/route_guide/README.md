# Route Guide — gRPC Go basics tutorial

Source: `grpc/grpc-go` tag `v1.85.0`, directory `examples/route_guide`

Tutorial: [https://grpc.io/docs/languages/go/basics/](https://grpc.io/docs/languages/go/basics/)

## Local adaptations

The upstream example lives inside the `google.golang.org/grpc/examples` module, so a few
things were changed to run inside this module:

- `option go_package` changed to `intro-grpc/route_guide/routeguide`.
- Server/client import the generated package as `intro-grpc/route_guide/routeguide`.
- TLS flags were removed from server and client; the tutorial runs plaintext.
- `testdata/route_guide_db.json` kept for reference; the server also embeds the same data
  and uses it when `-json_db_file` is empty.

Note: upstream `route_guide.proto` uses protobuf **editions 2023** (the tutorial text still
mentions proto3). `protoc` 28.3 + `protoc-gen-go` 1.36.11 handle it fine.

## Generate

From the `intro-grpc` directory:

```sh
protoc -I . \
  --go_out=. --go_opt=paths=source_relative \
  --go-grpc_out=. --go-grpc_opt=paths=source_relative \
  route_guide/routeguide/route_guide.proto
```

## Run

```sh
go run ./route_guide/server
# another terminal
go run ./route_guide/client
```
