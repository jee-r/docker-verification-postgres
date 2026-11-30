# Databasus verification image plus the PostGIS extensions it is missing
# (tiger geocoder, address standardizer), built per PG major.
#
# One stage per major so Renovate can parse and bump each pinned digest:
# a FROM built from an ARG cannot be tracked.
ARG PG_MAJOR=17

FROM docker.io/databasus/verification-postgres:12@sha256:beeffaf3c10a3abf6cf0a92038058713069a99d191d9362f97ee0c8179a327b9 AS base-12
FROM docker.io/databasus/verification-postgres:13@sha256:e2672dcd4e1f6885cdafd81959497e95107d6a414192696f01ac367cda22459a AS base-13
FROM docker.io/databasus/verification-postgres:14@sha256:e6ffc259abdcc312bf3bdf9c7590056de4bb7ad35b47ca1bcf3bac4d9adf2206 AS base-14
FROM docker.io/databasus/verification-postgres:15@sha256:c00577dcd2bfc1f1eca2dcd7530e0626b797a18bbfbdba9fe4d41488a99c2690 AS base-15
FROM docker.io/databasus/verification-postgres:16@sha256:c1eb3ad52b0661aa005206475efdb557bd242ec69dea2fc85c6acad6ef3bde2b AS base-16
FROM docker.io/databasus/verification-postgres:17@sha256:eaefe25489060833b2d5d38a8128e7455d3307ec254994f92e2ee838e1052cb3 AS base-17
FROM docker.io/databasus/verification-postgres:18@sha256:30ddbb3494d5539a72c31cafa2ab71da016ccc756cba4e3abcd7624f253cff8a AS base-18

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
