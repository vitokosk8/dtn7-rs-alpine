# syntax=docker/dockerfile:1.6
#
# Lightweight Alpine image with the dtn7-rs Bundle Protocol v7 (RFC 9171) tools:
# dtnd, dtnsend, dtnrecv, dtnping, dtnquery and dtntrigger.
#
# Build locally:
#   docker build -t dtn7-rs-alpine .

ARG DTN7_VERSION=0.21.0

# ---- Builder: compile dtn7-rs against musl --------------------------------
FROM rust:alpine AS builder
ARG DTN7_VERSION

# musl-dev and a C toolchain are needed by some transitive crates.
RUN apk add --no-cache musl-dev

# --locked uses the dependency versions pinned upstream (see README).
# Strip symbols to shrink the binaries.
RUN RUSTFLAGS="-C strip=symbols" \
    cargo install dtn7 --version "${DTN7_VERSION}" --locked --root /out

# ---- Runtime: minimal Alpine with only the binaries ----------------------
FROM alpine:3.20
LABEL org.opencontainers.image.title="dtn7-rs-alpine" \
      org.opencontainers.image.description="Bundle Protocol v7 (RFC 9171) daemon and tools based on dtn7-rs" \
      org.opencontainers.image.source="https://github.com/vitokosk8/dtn7-rs-alpine" \
      org.opencontainers.image.licenses="MIT OR Apache-2.0"

COPY --from=builder /out/bin/ /usr/local/bin/

# Default node configuration can be overridden with CLI flags at runtime.
# Example: docker run ... dtnd -n node1 -r epidemic -C mtcp -e incoming
ENTRYPOINT ["dtnd"]
CMD ["--help"]
