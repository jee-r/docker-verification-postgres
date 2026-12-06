# Databasus verification image plus the PostGIS extensions it is missing
# (tiger geocoder, address standardizer), built per PG major.
#
# One stage per major so Renovate can parse and bump each pinned digest:
# a FROM built from an ARG cannot be tracked.
ARG PG_MAJOR=17

FROM docker.io/databasus/verification-postgres:12@sha256:02dda0166778b95bbc33c0357cc7ebef0a3b9b2446c6303366015f3246d630d6 AS base-12
FROM docker.io/databasus/verification-postgres:13@sha256:188f5897b0b4502f7d723c84baf973bbde2f67ef8cf92cf581ad12806f486cad AS base-13
FROM docker.io/databasus/verification-postgres:14@sha256:1af3823b3c21171bcaffaf7f6466c57b0c660393e95bb4bb1184ce97090df3a4 AS base-14
FROM docker.io/databasus/verification-postgres:15@sha256:a038f78a4f67cd90f404de90eab20d643fffb2bd7c8469073998bcc8bba73559 AS base-15
FROM docker.io/databasus/verification-postgres:16@sha256:ebeac6ecbbea18186aae4b19ba33e8a8ce589f585a43f196bd1de6de1a8e47bc AS base-16
FROM docker.io/databasus/verification-postgres:17@sha256:c9a80e01cec50e750b255eb895d46e35347d6e5f142e2fdc3af25a0cea7bdab1 AS base-17
FROM docker.io/databasus/verification-postgres:18@sha256:80de0bf4e3481f776dd064d62b2597df1e3fc8225d370dab6bb9a0e4cc303415 AS base-18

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
