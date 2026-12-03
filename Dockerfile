# syntax=docker/dockerfile:1
# check=error=true
FROM ubuntu:26.04@sha256:a8417def3fc37c2d8cf513fe69ef871d415a45a27847779fae461c5047710edd AS base

LABEL maintainer="hi@beevelop.com" \
      org.label-schema.schema-version="1.0" \
      org.label-schema.name="Beevelop Base Image" \
      org.label-schema.description="Base Image for all of Beevelop's images - based on Ubuntu 26.04 LTS." \
      org.label-schema.vendor="Maik Hummel (beevelop)" \
      org.label-schema.url="https://github.com/beevelop/docker-base" \
      org.label-schema.usage="https://github.com/beevelop/docker-base/blob/latest/README.md" \
      org.label-schema.vcs-url="https://github.com/beevelop/docker-base.git" \
      org.label-schema.license="MIT" \
      org.opencontainers.image.title="Beevelop Base Image" \
      org.opencontainers.image.description="Base Image for all of Beevelop's images - based on Ubuntu 26.04 LTS." \
      org.opencontainers.image.licenses="MIT" \
      org.opencontainers.image.authors="Maik Hummel (beevelop)" \
      org.opencontainers.image.vendor="Maik Hummel (beevelop)" \
      org.opencontainers.image.url="https://github.com/beevelop/docker-base" \
      org.opencontainers.image.documentation="https://github.com/beevelop/docker-base/blob/latest/README.md" \
      org.opencontainers.image.source="https://github.com/beevelop/docker-base.git"

ENV TERM=xterm TZ=UTC

# Keep package metadata, upgrades and installation in one layer.
RUN export DEBIAN_FRONTEND=noninteractive \
    && apt-get update \
    && apt-get upgrade -y \
    && apt-get install -y --no-install-recommends ca-certificates locales tzdata \
    && ln -sf "/usr/share/zoneinfo/${TZ}" /etc/localtime \
    && dpkg-reconfigure tzdata \
    && locale-gen en_US.UTF-8 \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

ENV LANG=en_US.UTF-8 \
    LANGUAGE=en_US:en \
    LC_ALL=en_US.UTF-8
