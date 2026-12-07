# Databasus verification image plus the PostGIS extensions it is missing
# (tiger geocoder, address standardizer), built per PG major.
#
# One stage per major so Renovate can parse and bump each pinned digest:
# a FROM built from an ARG cannot be tracked.
ARG PG_MAJOR=17

FROM docker.io/databasus/verification-postgres:12@sha256:38fa2d09851af8b5a5ba9786b8318956f53d7ebe476888f355f501dd9f6b1744 AS base-12
FROM docker.io/databasus/verification-postgres:13@sha256:68642bfcb58c304e3afd9409b6d692a4d055d992f00c31d41e74fd8855f89b7c AS base-13
FROM docker.io/databasus/verification-postgres:14@sha256:3bcdab2db0ecc794bc95251e33c4b80386032d1d4225dd1c69e91225088167ce AS base-14
FROM docker.io/databasus/verification-postgres:15@sha256:415507a37b468871e805b3ddc1d9b1490e68243615b492bddedbfd029fa64529 AS base-15
FROM docker.io/databasus/verification-postgres:16@sha256:ee74cc25db477ef11be39d30d63d3c08b05da609b2244eca3f5e7c82274eb669 AS base-16
FROM docker.io/databasus/verification-postgres:17@sha256:6dc49ec59af84db9529b5c0749a0691a6062efbe21be347c94d493a3e582c1df AS base-17
FROM docker.io/databasus/verification-postgres:18@sha256:8ac837e3c594b0d4aee23518a5c310291a117a646c9f474b2bf1e95f0715be0a AS base-18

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
