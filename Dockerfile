FROM rust:latest AS builder

RUN apt-get update && apt-get install -y \
    pkg-config libssl-dev build-essential git \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# دانلود و پچ کردن grammers
RUN git clone https://codeberg.org/Lonami/grammers /grammers && \
    cd /grammers && git checkout 9fef0bae1e59b6138ae7777c783983934a80e129

COPY . /app

RUN cd /grammers && git apply /app/patches/grammers.patch

RUN cargo build --release
