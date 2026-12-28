# Databasus verification image plus the PostGIS extensions it is missing
# (tiger geocoder, address standardizer), built per PG major.
#
# One stage per major so Renovate can parse and bump each pinned digest:
# a FROM built from an ARG cannot be tracked.
ARG PG_MAJOR=17

FROM docker.io/databasus/verification-postgres:12@sha256:546fa2105e06bfaf0957ba35cdb89d408a93c41827faa297971f8b5ac905c0b1 AS base-12
FROM docker.io/databasus/verification-postgres:13@sha256:c58d854da7a8d9b360147c06f6bef6d8cfbc94d1ccbedd3a9fe266a23b621e39 AS base-13
FROM docker.io/databasus/verification-postgres:14@sha256:3e6b8105bd2a5d705faf0f05a4fb5a32a92c0b9ab908f8b203098ad53e9590f6 AS base-14
FROM docker.io/databasus/verification-postgres:15@sha256:a65ac7ab8a51a6d3a927769f081fbc2981179a256797e062beb80ef19c5391ef AS base-15
FROM docker.io/databasus/verification-postgres:16@sha256:f055d923e6a42f19ef999504835ae7f1c5f61bbeb8f558a58859af4b88c8feb5 AS base-16
FROM docker.io/databasus/verification-postgres:17@sha256:507ff79708900588cbe6cce93c0f036673a96542b253a6aaa8725c42616eca95 AS base-17
FROM docker.io/databasus/verification-postgres:18@sha256:f06b6c8f5fbfb01616fef9ffd01f8d2ed99fd1f365a42a17382f548034ae87b1 AS base-18
FROM docker.io/databasus/verification-postgres:19@sha256:6cd4139687fa83011a7b21ba75dedffde3b36826dfd1944354d2b4765f54f73c AS base-19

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
