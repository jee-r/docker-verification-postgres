# Databasus verification image plus the PostGIS extensions it is missing
# (tiger geocoder, address standardizer), built per PG major.
#
# One stage per major so Renovate can parse and bump each pinned digest:
# a FROM built from an ARG cannot be tracked.
ARG PG_MAJOR=17

FROM docker.io/databasus/verification-postgres:12@sha256:b4e322a5e9e6468abd228f3c5118d701501d56c281eb3afe5a75ba4e58bfed31 AS base-12
FROM docker.io/databasus/verification-postgres:13@sha256:482b764dc6586ec467d08ec21a45c5194515456364f6b10cc53579d205cbd084 AS base-13
FROM docker.io/databasus/verification-postgres:14@sha256:d9c48103ffb9a769e618227e3d536eb94a41be7345951302853a993656115e55 AS base-14
FROM docker.io/databasus/verification-postgres:15@sha256:3df117ee57242991382b7fe0b9c9eeec283b20a71b06ce8901101d1124c959c7 AS base-15
FROM docker.io/databasus/verification-postgres:16@sha256:2f4c83a13465ca694ecc53190b0948ac763f3a678f72124412d1d56e1caabffe AS base-16
FROM docker.io/databasus/verification-postgres:17@sha256:7f250b840b83c8e1de8a98748dd11fbfd7d68a733431a4b910464401c4c93f93 AS base-17
FROM docker.io/databasus/verification-postgres:18@sha256:e58c10f36d0b7e48a050033283b834c49b75afbd10d724322025705148e70099 AS base-18
FROM docker.io/databasus/verification-postgres:19@sha256:1059d0cc3159a9b0fe836513cde130bd0b0a7630b5274fe7ea835112c2155fec AS base-19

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
