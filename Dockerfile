# Databasus verification image plus the PostGIS extensions it is missing
# (tiger geocoder, address standardizer), built per PG major.
#
# One stage per major so Renovate can parse and bump each pinned digest:
# a FROM built from an ARG cannot be tracked.
ARG PG_MAJOR=17

FROM docker.io/databasus/verification-postgres:12@sha256:88e2d7b24fac6bd2711fb26b522f0c5da5b48f3bc1a037acb8b0dd3eb0187367 AS base-12
FROM docker.io/databasus/verification-postgres:13@sha256:04fbc4ad57d75428670bf20b837fe6ae8d7b6ce9c51a4d1c4225e1547c486177 AS base-13
FROM docker.io/databasus/verification-postgres:14@sha256:8a7e1c33d4895215043e2a349eea1420aa4cff882d0d0623a71a9b7552d8bce7 AS base-14
FROM docker.io/databasus/verification-postgres:15@sha256:59f6fc652cec2154fc0686eb6d3edd1ab1611633f6336fe812611c4363a2a0c7 AS base-15
FROM docker.io/databasus/verification-postgres:16@sha256:48b7aef289f7c03bae3caf4a8d6958973138533499fdbdac493d3c7db9ee630e AS base-16
FROM docker.io/databasus/verification-postgres:17@sha256:17c12a119a46cd77b8c64f4a71e316c1d0efc00b01b5fe5132cf92aae5e290bf AS base-17
FROM docker.io/databasus/verification-postgres:18@sha256:05b50ad7e700c7f48a958f4b627ebf8e2a54bfbe87ca7e8f116e5836e5d27966 AS base-18
FROM docker.io/databasus/verification-postgres:19@sha256:47917ee06966315eb42c3ba5474e8841bacddd6c5607c95e2b8735cec0a82f7f AS base-19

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
