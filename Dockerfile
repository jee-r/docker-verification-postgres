# Databasus verification image plus the PostGIS extensions it is missing
# (tiger geocoder, address standardizer), built per PG major.
#
# One stage per major so Renovate can parse and bump each pinned digest:
# a FROM built from an ARG cannot be tracked.
ARG PG_MAJOR=17

FROM docker.io/databasus/verification-postgres:12@sha256:8f228555f9856560d5b2cc5db30899283695fe5b90cb57d02dce3e40db87dfc5 AS base-12
FROM docker.io/databasus/verification-postgres:13@sha256:5ccabbdcf3e9779ec3fb0e568f69d73e3cee22c1ae4f3e49bb2ab02d16987951 AS base-13
FROM docker.io/databasus/verification-postgres:14@sha256:15a0dcadd242c4ebea9788bdfcc4bcf3305d32e5cb23e3e5689ccc163a136c2b AS base-14
FROM docker.io/databasus/verification-postgres:15@sha256:d1f4f7cf35731a6adcab3ac628c9626efa5506784ef65c1d262122d163a754e3 AS base-15
FROM docker.io/databasus/verification-postgres:16@sha256:1f08eef233c14784162b6866fc84db43faa7a7fae9a31374958d2847c5a01188 AS base-16
FROM docker.io/databasus/verification-postgres:17@sha256:343a8fb8aea92111aff27ed606545beea3ac3d1c0a0e90e96928f6f47cb7af4a AS base-17
FROM docker.io/databasus/verification-postgres:18@sha256:4c0332b3f66da84fa3bc73bae09ac27449df298d0104f90dcc28fb7ff3111a89 AS base-18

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
