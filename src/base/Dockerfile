# syntax=docker/dockerfile:1

ARG MISE_VERSION=2026.12.15-debian@sha256:e6f6997b8df5a28acc2038182023fe3c8e4f2662adca6364273dad9686f69690
FROM ghcr.io/jdx/mise:${MISE_VERSION} AS mise

FROM debian:trixie-slim@sha256:8aa5a7bf5a1955bddbe7d74fcdd0b91ab30e74362a8b73af672b0481b35b44a0 AS base

ARG USER_NAME=dev
ARG USER_UID=1000
ARG USER_GID=1000
ARG USER_HOME=/home/${USER_NAME}
ARG MISE_DIR=${USER_HOME}/.local/share/mise
ARG DEBIAN_FRONTEND=noninteractive

ENV TZ=UTC \
    LANG=C.UTF-8 \
    LC_ALL=C.UTF-8 \
    MISE_DATA_DIR=${MISE_DIR} \
    MISE_CONFIG_DIR=${USER_HOME}/.config/mise \
    MISE_CACHE_DIR=${USER_HOME}/.cache/mise \
    PATH="${MISE_DIR}/shims:${PATH}"

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
    sudo-rs curl wget less vim git starship bash-completion build-essential ca-certificates \
    && apt-get distclean

COPY --from=mise /usr/local/bin/mise /usr/local/bin/mise

RUN --mount=type=bind,source=setup.sh,target=/tmp/setup.sh \
    USER_NAME="${USER_NAME}" USER_UID="${USER_UID}" USER_GID="${USER_GID}" USER_HOME="${USER_HOME}" \
    bash /tmp/setup.sh

USER ${USER_NAME}
WORKDIR ${USER_HOME}

ARG IMAGE_VERSION=2026.12.2
ARG VCS_REF=unknown
ARG BUILD_DATE=unknown
LABEL org.opencontainers.image.authors="Yuri Freitas <https://github.com/yur1freitas>" \
    org.opencontainers.image.title="devcontainers-base" \
    org.opencontainers.image.description="Rootless development container with build tools, git, starship, bash completion and sudo-rs. Do NOT use in production under any circumstances" \
    org.opencontainers.image.source="https://github.com/yur1freitas/devcontainers" \
    org.opencontainers.image.licenses="MIT" \
    org.opencontainers.image.version="${IMAGE_VERSION}" \
    org.opencontainers.image.revision="${VCS_REF}" \
    org.opencontainers.image.created="${BUILD_DATE}"
