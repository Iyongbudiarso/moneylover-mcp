# Build image for ClusterFuzzLite. Pinned by digest; Dependabot (docker) keeps it fresh.
FROM gcr.io/oss-fuzz-base/base-builder-rust:v1@sha256:99ce521d18330119973205ac941a46f3aa5a1b13eb41d193127d1a1321e95c84
COPY . $SRC/moneylover-mcp
WORKDIR $SRC/moneylover-mcp
COPY .clusterfuzzlite/build.sh $SRC/
