# Databasus verification image plus the PostGIS extensions it is missing
# (tiger geocoder, address standardizer), built per PG major.
#
# One stage per major so Renovate can parse and bump each pinned digest:
# a FROM built from an ARG cannot be tracked.
ARG PG_MAJOR=17

FROM docker.io/databasus/verification-postgres:12@sha256:28d9a62bca1666ee5aaedd67274ba002797690503975bacfca3d1afe21c9bc76 AS base-12
FROM docker.io/databasus/verification-postgres:13@sha256:008213ee51860d584baa79b5d02e5c412f4db31898f0a92d88957d193295a0cd AS base-13
FROM docker.io/databasus/verification-postgres:14@sha256:40effcb62ca013ae7b5a4ef345a69b1695271ef2c2dac2921183d8390d03510c AS base-14
FROM docker.io/databasus/verification-postgres:15@sha256:6603e7d4b94fa3f1d5e5c7bcbfe24946d31699dfe60ec27f5b896e517d4b40b0 AS base-15
FROM docker.io/databasus/verification-postgres:16@sha256:fba2dc9a259658c901e050c46a524885f64dadf259ad25c54e98f1b9e1abd86e AS base-16
FROM docker.io/databasus/verification-postgres:17@sha256:4bf9b9edcea2be0160548911a2de5e656366c545a5860f5fce2e85b42b443844 AS base-17
FROM docker.io/databasus/verification-postgres:18@sha256:832a3f41dab3afc3bd2a50ccd40f756d1960afdae72558022cc27144b2d85d00 AS base-18
FROM docker.io/databasus/verification-postgres:19@sha256:8c85035a7dfa22f632c8e3508ced448cddee402b750a18b8c174b8789ffa56a2 AS base-19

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
