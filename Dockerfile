# Databasus verification image plus the PostGIS extensions it is missing
# (tiger geocoder, address standardizer), built per PG major.
#
# One stage per major so Renovate can parse and bump each pinned digest:
# a FROM built from an ARG cannot be tracked.
ARG PG_MAJOR=17

FROM docker.io/databasus/verification-postgres:12@sha256:8b61cf2b1d7b6c70f98aaf22bda1678268d34c17250c8a9e6115424b38d0c1cd AS base-12
FROM docker.io/databasus/verification-postgres:13@sha256:f5f1eb018167d2b941db96f9c0e9e04cf2bab3a1099d814182f4d29e972c6d74 AS base-13
FROM docker.io/databasus/verification-postgres:14@sha256:95260ae6b81f5f5815cef1d63d9c032726079799abb2ab58e30b67b4caff8bb4 AS base-14
FROM docker.io/databasus/verification-postgres:15@sha256:ba4743b0e4122076b0049fa954c219bdf6ecf643cace750447cc02e6c38c4dd3 AS base-15
FROM docker.io/databasus/verification-postgres:16@sha256:98040205e7812ff1831a4ed1407f2e78ccaad7019e72e3023ac44d665c63e11a AS base-16
FROM docker.io/databasus/verification-postgres:17@sha256:d1f83c535ee1116df5c5b2d55d867fcdde02347f5215c42032f481846224e731 AS base-17
FROM docker.io/databasus/verification-postgres:18@sha256:d45fb31aeaa993eccd0a94de835c182e0b87b5ddf3437f88a1d3d85570441641 AS base-18
FROM docker.io/databasus/verification-postgres:19@sha256:c266eadf7b220d5d4b4a2b92de78b16fc0d4381cb2927ddf6a948804de259f59 AS base-19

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
