# Builds the Rattle compiler once, from source. Expect 4-6 hours on 12 cores with 32 GiB of RAM.
# Usage: docker build --build-arg RATTLE_COMMIT=$(cat RATTLE_COMMIT) -t rattle-toolchain:3237c14 toolchain
FROM --platform=linux/amd64 ubuntu:24.04

ARG RATTLE_COMMIT
RUN test -n "$RATTLE_COMMIT"

RUN apt-get update \
 && apt-get install -y --no-install-recommends build-essential git curl ca-certificates bash coreutils \
 && rm -rf /var/lib/apt/lists/*

RUN curl -fsSL -o /usr/local/bin/bazel \
      https://github.com/bazelbuild/bazelisk/releases/latest/download/bazelisk-linux-amd64 \
 && chmod +x /usr/local/bin/bazel

ENV RUSTUP_HOME=/opt/rustup CARGO_HOME=/opt/cargo PATH=/opt/cargo/bin:$PATH
RUN curl -fsSL https://sh.rustup.rs | sh -s -- -y --profile minimal

RUN git init /opt/rattle \
 && git -C /opt/rattle remote add origin https://github.com/anthropics/rattle.git \
 && git -C /opt/rattle fetch --depth 1 origin "$RATTLE_COMMIT" \
 && git -C /opt/rattle checkout FETCH_HEAD

# Steps from rattle/README.md, "Building from source".
WORKDIR /opt/rattle/rattle
RUN (cd ../antt && rustup target add x86_64-unknown-linux-musl) && ./bootstrap.sh

WORKDIR /work
