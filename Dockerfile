# Base images are pinned by digest (the tag is kept for readability); Dependabot
# (docker) proposes updates.
FROM rust:1.101-slim-bookworm@sha256:caa025454039d15b7ee1b7b546feda744fd691614fb9a9299c92b33459e0d7de AS build
WORKDIR /src
COPY Cargo.toml Cargo.lock ./
COPY src ./src
RUN cargo build --locked --release

FROM debian:bookworm-slim@sha256:8fc23199a66929a35c183c2592c022cd5a99f07fd512fc0e1b9cee4b7329fe2c
# The OS trust store is what the server checks Money Lover's certificates against.
RUN apt-get update \
    && apt-get install -y --no-install-recommends ca-certificates \
    && rm -rf /var/lib/apt/lists/* \
    && useradd --create-home --uid 10001 moneylover
COPY --from=build /src/target/release/moneylover-mcp /usr/local/bin/moneylover-mcp
USER moneylover
# Speaks MCP over stdio. Run `moneylover-mcp login` to store a token, or pass
# MONEYLOVER_EMAIL and MONEYLOVER_PASSWORD as secrets. Writes are off unless the
# container is started with MONEYLOVER_ALLOW_WRITE=true.
ENTRYPOINT ["moneylover-mcp"]
