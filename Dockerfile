# Databasus verification image plus the PostGIS extensions it is missing
# (tiger geocoder, address standardizer), built per PG major.
#
# One stage per major so Renovate can parse and bump each pinned digest:
# a FROM built from an ARG cannot be tracked.
ARG PG_MAJOR=17

FROM docker.io/databasus/verification-postgres:12@sha256:fc49c089229e9cea2c7145bb4845cc37097526add822f620517bb682f7e37ffe AS base-12
FROM docker.io/databasus/verification-postgres:13@sha256:68ef360b7e757a5d0760a99892f6cc90a28ebb363eae96bdd9269e5948c843bf AS base-13
FROM docker.io/databasus/verification-postgres:14@sha256:4576b151ecee301a20441564f1e19ec82fa31b9465631512ee531713107ad5d3 AS base-14
FROM docker.io/databasus/verification-postgres:15@sha256:9a51d876bee0d80f942993d9f9f656914773eda1d8f8e75b9ef51c1b097a822a AS base-15
FROM docker.io/databasus/verification-postgres:16@sha256:0b77f231a08fd4a5d79289d32ba1a817d4ff8e1bc87c3149dae6240897e4841a AS base-16
FROM docker.io/databasus/verification-postgres:17@sha256:b4e7108a4418bbba6e2bb4ec19e950a6e34607d9e0c1a499c778cb5328ec10da AS base-17
FROM docker.io/databasus/verification-postgres:18@sha256:736e77697a125bc139ca93c8ebdf41d5f208afe3255017c256d137fe05f21170 AS base-18
FROM docker.io/databasus/verification-postgres:19@sha256:b8592c017482daef61bc736ee1a1ffbfc0bdc2c5acb908b5f13b350f23295709 AS base-19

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
