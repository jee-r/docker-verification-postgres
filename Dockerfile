# Databasus verification image plus the PostGIS extensions it is missing
# (tiger geocoder, address standardizer), built per PG major.
#
# One stage per major so Renovate can parse and bump each pinned digest:
# a FROM built from an ARG cannot be tracked.
ARG PG_MAJOR=17

FROM docker.io/databasus/verification-postgres:12@sha256:7534259e0c4f457eca8fa94a311616a2e6f9f038db16cf1a949a6ac439bb1d0c AS base-12
FROM docker.io/databasus/verification-postgres:13@sha256:6552f8f4c6ed5f8d0926e767e99280cf3f97dad7b6ecc7d6343c917a25f93ed1 AS base-13
FROM docker.io/databasus/verification-postgres:14@sha256:317ac119a0f64a70ad37945d78ff888abdb529239feeaddc5f77c2f8935385ab AS base-14
FROM docker.io/databasus/verification-postgres:15@sha256:b464ca08012b316ca1380a522fea896f971e732ab5d79324822f8e2a0290b21d AS base-15
FROM docker.io/databasus/verification-postgres:16@sha256:8cc9189a24285f76320002fa8ded05bbe77473b5074ace84cd8d96a8361199bd AS base-16
FROM docker.io/databasus/verification-postgres:17@sha256:596ca5f728a2e1fdcbf6b341e6bf42d35b42a30f4f8f3d67ca2d5222ed4aa248 AS base-17
FROM docker.io/databasus/verification-postgres:18@sha256:e9e4222c2c323d0ad3b12b517b4cb2935025ca85bde0e326566dd0b29457aa9a AS base-18

FROM base-${PG_MAJOR}

# ARGs declared before FROM are not visible in the build stage.
ARG PG_MAJOR

LABEL org.opencontainers.image.source="https://github.com/jee-r/docker-verification-postgres" \
      org.opencontainers.image.description="Databasus verification-postgres image with the PostGIS tiger geocoder and address standardizer" \
      org.opencontainers.image.licenses="Apache-2.0"

# Apache-2.0 section 4: ship the license and the NOTICE (which reproduces the
# Databasus NOTICE and lists our changes) with the redistributed image.
COPY LICENSE NOTICE /usr/share/doc/verification-postgres/

# The scripts are bind-mounted, not copied, so nothing extra lands in the image.
RUN --mount=type=bind,source=scripts,target=/tmp/scripts \
    sh /tmp/scripts/install.sh "${PG_MAJOR}"
