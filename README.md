# dtn7-rs-alpine

[Leer en español](README.es.md)

A lightweight Alpine-based container image of [dtn7-rs](https://github.com/dtn7/dtn7-rs),
a Rust implementation of the Bundle Protocol version 7 ([RFC 9171](https://www.rfc-editor.org/rfc/rfc9171)).

The image contains the daemon `dtnd` and the command-line tools `dtnsend`, `dtnrecv`,
`dtnping`, `dtnquery` and `dtntrigger`.

## Image

Images are published to the GitHub Container Registry:

```
ghcr.io/vitokosk8/dtn7-rs-alpine:latest
```

Pull for your architecture (`linux/amd64` or `linux/arm64`):

```sh
docker pull ghcr.io/vitokosk8/dtn7-rs-alpine:latest
```

## Build locally

```sh
docker build -t dtn7-rs-alpine .
```

The dtn7-rs version is pinned with the `DTN7_VERSION` build argument (default `0.21.0`):

```sh
docker build --build-arg DTN7_VERSION=0.21.0 -t dtn7-rs-alpine .
```

## Quick check

```sh
docker run --rm ghcr.io/vitokosk8/dtn7-rs-alpine:latest --help
```

## Running a node

The entrypoint is `dtnd`, so pass its options directly. For example, a node with
epidemic routing and the MTCP convergence layer:

```sh
docker run --rm ghcr.io/vitokosk8/dtn7-rs-alpine:latest \
  -n node1 -r epidemic -C mtcp -e incoming
```

Run `dtnd --help` for all options.

## Continuous integration

The workflow in `.github/workflows/docker.yml` builds a multi-architecture image
(`linux/amd64`, `linux/arm64`) and pushes it to GHCR on pushes to `main` and on
`v*` tags. Pull requests build the image without pushing it.

## License

Dual-licensed under MIT or Apache-2.0, matching dtn7-rs. See the upstream project for details.
