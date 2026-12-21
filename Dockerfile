# Databasus verification image plus the PostGIS extensions it is missing
# (tiger geocoder, address standardizer), built per PG major.
#
# One stage per major so Renovate can parse and bump each pinned digest:
# a FROM built from an ARG cannot be tracked.
ARG PG_MAJOR=17

FROM docker.io/databasus/verification-postgres:12@sha256:6d62376464980d1dc552b6d40a721b88e007f8baf58e9fe8419907986f61bba8 AS base-12
FROM docker.io/databasus/verification-postgres:13@sha256:afd98f96b056e238df7a33aa7adcf4121f66fbcbb0a5e28210c7c162c482efac AS base-13
FROM docker.io/databasus/verification-postgres:14@sha256:d7cb4b9dfe0339e87ca3eac8d61fb3e93dbc43fe4ed75008458a70e611cb63e6 AS base-14
FROM docker.io/databasus/verification-postgres:15@sha256:76d0bac38e3012d0daf9211e9fc52848a37b1ad10e77629b859bfdac85a4e9b0 AS base-15
FROM docker.io/databasus/verification-postgres:16@sha256:2e7530c6dbf15f2fa398df931c8f130a74182e6cd86a8dccd2f015e9e48ab96f AS base-16
FROM docker.io/databasus/verification-postgres:17@sha256:9a6e5a8b52ffd914a35b4132f1ec8c923bbdd95ab1387889f89f3c8db3deae68 AS base-17
FROM docker.io/databasus/verification-postgres:18@sha256:5d1a1e218d6199d607e88b3b80662693da688bd69556e76dac61cd205e3d95bf AS base-18
FROM docker.io/databasus/verification-postgres:19@sha256:d2de1ed37bc3dc228615549e82d3daed3420e4c1fd8de16e304598863aeeb8bf AS base-19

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
