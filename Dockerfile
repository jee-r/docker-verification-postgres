# Databasus verification image plus the PostGIS extensions it is missing
# (tiger geocoder, address standardizer), built per PG major.
#
# One stage per major so Renovate can parse and bump each pinned digest:
# a FROM built from an ARG cannot be tracked.
ARG PG_MAJOR=17

FROM docker.io/databasus/verification-postgres:12@sha256:1d6cd8af04dcd2745b76fb79ae68a9cbf9cc830c5aab050145476ed0017c5ff8 AS base-12
FROM docker.io/databasus/verification-postgres:13@sha256:f130d9213cf0d30fcaa85de2ab971efa393e3ab13c1e3c1f6d52511e35a822a4 AS base-13
FROM docker.io/databasus/verification-postgres:14@sha256:b8f505277007984220fe77f37a3fa87f746bb5466c643ddea1ec4eb92a4fc743 AS base-14
FROM docker.io/databasus/verification-postgres:15@sha256:30be831f82ecb07fd3ede73c45456a3e435c75242a175872803010a6f23020ac AS base-15
FROM docker.io/databasus/verification-postgres:16@sha256:d8f6a80026508d1a78e52a9c2c1f528c0a63aeb66515e8e97aae5e5123696c4b AS base-16
FROM docker.io/databasus/verification-postgres:17@sha256:48441ae79e1253d3d2d801272cf17a53a4d6c87224eb455337b63861e5ebf525 AS base-17
FROM docker.io/databasus/verification-postgres:18@sha256:bbdfe245b463cd4929646f4186270e6a6295c06f5a69c1bb526a1a0edf02597f AS base-18
FROM docker.io/databasus/verification-postgres:19@sha256:5c0935eac62fb75650898e4a30d28ca836614df1405327d1000800de9fe3f739 AS base-19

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
