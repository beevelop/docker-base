![GitHub Workflow Status](https://img.shields.io/github/actions/workflow/status/beevelop/docker-base/docker.yml?style=for-the-badge)
![Docker Pulls](https://img.shields.io/docker/pulls/beevelop/base.svg?style=for-the-badge)
![Docker Stars](https://img.shields.io/docker/stars/beevelop/base?style=for-the-badge)
![Docker Image Size (tag)](https://img.shields.io/docker/image-size/beevelop/base/latest?style=for-the-badge)
![License](https://img.shields.io/github/license/beevelop/docker-base?style=for-the-badge)
[![GitHub release](https://img.shields.io/github/release/beevelop/docker-base.svg?style=for-the-badge)](https://github.com/beevelop/docker-base/releases)
![GitHub Release Date](https://img.shields.io/github/release-date/beevelop/docker-base?style=for-the-badge)
![CalVer](https://img.shields.io/badge/CalVer-YYYY.MM.MICRO-22bfda.svg?style=for-the-badge)
[![Beevelop](https://img.shields.io/badge/-%20Made%20with%20%F0%9F%8D%AF%20by%20%F0%9F%90%9Dvelop-blue.svg?style=for-the-badge)](https://beevelop.com)

# beevelop/base

Ubuntu 26.04 LTS base image with CA certificates, UTC time zone data, and an `en_US.UTF-8` locale. It is published for `linux/amd64`, `linux/arm64`, `linux/arm/v7`, `linux/s390x`, and `linux/ppc64le`.

## Use the image

```sh
docker pull beevelop/base:latest
docker run --rm -it beevelop/base:latest bash
```

Use a [release tag](https://github.com/beevelop/docker-base/releases) or an image digest for repeatable builds. Default-branch builds and versioned releases update `latest`. Scheduled builds also publish `nightly`.

The base image defaults to root so downstream Dockerfiles can install packages. Create an application user before running your service.

```dockerfile
FROM beevelop/base:latest
RUN useradd --create-home appuser
USER appuser
WORKDIR /home/appuser
```

Set `DEBIAN_FRONTEND=noninteractive` on individual package installation commands when needed. Define a health check specific to the application in the derived image.

## Build and verify

```sh
docker build --check .
docker build -t beevelop/base:local .
docker run --rm beevelop/base:local locale charmap
```

The [Docker Image workflow](https://github.com/beevelop/docker-base/actions/workflows/docker.yml) checks the Dockerfile and smoke-tests the native image before publishing. Release builds attach an SBOM and provenance, sign the published digest, and upload vulnerability scan results.

To verify a rolling image with [Cosign](https://docs.sigstore.dev/cosign/):

```sh
cosign verify \
  --certificate-oidc-issuer https://token.actions.githubusercontent.com \
  --certificate-identity https://github.com/beevelop/docker-base/.github/workflows/docker.yml@refs/heads/latest \
  beevelop/base:latest
```

If the image was published from a version tag, verify that tag with the certificate identity ending in `refs/tags/<release-tag>`.

## Related images

[Java](https://github.com/beevelop/docker-java), [Android](https://github.com/beevelop/docker-android), [Android + Node.js](https://github.com/beevelop/docker-android-nodejs), [Cordova](https://github.com/beevelop/docker-cordova), and [Ionic](https://github.com/beevelop/docker-ionic) build on this image directly or indirectly.

[MIT license](LICENSE)
