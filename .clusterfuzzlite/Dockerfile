# Build image for ClusterFuzzLite. Pinned by digest; Dependabot (docker) keeps it fresh.
FROM gcr.io/oss-fuzz-base/base-builder-rust:v1@sha256:a7dbc7e68e33c4cc6b5fb4457cfbd0403fa9817306903e4fb1e15fed5bf3cf93
COPY . $SRC/moneylover-mcp
WORKDIR $SRC/moneylover-mcp
COPY .clusterfuzzlite/build.sh $SRC/
