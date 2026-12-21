# syntax=docker/dockerfile:1

ARG MISE_VERSION=2026.12.10-debian@sha256:322d390f9284732c4388983676219458ba15a19b608d80b66d4a0d5af026b0a4
FROM ghcr.io/jdx/mise:${MISE_VERSION} AS mise

FROM debian:trixie-slim@sha256:faa19aad47c2bab02ff384beff2e98af8a452d6a089015a639b502e123d48979 AS base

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
