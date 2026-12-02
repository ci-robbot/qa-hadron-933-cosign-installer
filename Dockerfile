# QA stand-in for the hadron Dockerfile: same FROM pattern for source images.
ARG SOURCES_REPO=ghcr.io/kairos-io/hadron-sources
ARG ACL_VERSION=2.4.0
ARG ZLIB_VERSION=1.4
ARG TZDATA_VERSION=2026f
FROM alpine:3.24.4@sha256:f59abe656b692d901e184be3445e084786602108599d2a51d229c0f5a48c71bf AS alpine-base
FROM ${SOURCES_REPO}/acl:${ACL_VERSION} AS acl-download
FROM ${SOURCES_REPO}/zlib:${ZLIB_VERSION} AS zlib-download
FROM ${SOURCES_REPO}/tzdata:${TZDATA_VERSION} AS tzdata-download
FROM alpine-base AS toolchain
COPY --from=acl-download /sources/downloads/acl.tar.gz /src/
COPY --from=zlib-download /sources/downloads/zlib.tar.gz /src/
RUN tar -tzf /src/acl.tar.gz | head -1 > /src/acl.list
FROM toolchain AS container
COPY --from=tzdata-download /sources/downloads/tzdata.tar.gz /src/
