# Databasus verification image plus the PostGIS extensions it is missing
# (tiger geocoder, address standardizer), built per PG major.
#
# One stage per major so Renovate can parse and bump each pinned digest:
# a FROM built from an ARG cannot be tracked.
ARG PG_MAJOR=17

FROM docker.io/databasus/verification-postgres:12@sha256:d1e5741316b698b2c082f75e336f1b38338e27af5b0a035b3561da9b740c3974 AS base-12
FROM docker.io/databasus/verification-postgres:13@sha256:8af1375b0270aad32a920635058822384173520d4122741d50b2ec0720d02142 AS base-13
FROM docker.io/databasus/verification-postgres:14@sha256:7fdfa98f715e84d72fc09311b2cd5e6f515bc68bea48ff58c957ca2b0bf02b4a AS base-14
FROM docker.io/databasus/verification-postgres:15@sha256:ea96037a83063e85a5205aab7b5e5720aee35c3875368653a58241dec779190f AS base-15
FROM docker.io/databasus/verification-postgres:16@sha256:c33e739b4adfc60c7e6c1e3151397e75c87d51a79d6d2ee14094cb82f7f564fe AS base-16
FROM docker.io/databasus/verification-postgres:17@sha256:b6c63e7a2f190d386e6b92e30ff1f08b908a3683f1fae37517a49ee1f63f82ca AS base-17
FROM docker.io/databasus/verification-postgres:18@sha256:73f22c3e26f386a7e481a12d734ab894cd19bcd5e570318b3b0abe988cbb73a5 AS base-18
FROM docker.io/databasus/verification-postgres:19@sha256:e7342bbc938b4730a4d51bcf74c7e73e6ccfcfaa9dcbfdda849e25c600da3d09 AS base-19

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
