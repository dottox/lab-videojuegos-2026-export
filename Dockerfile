ARG ALPINE_VERSION=3.22
ARG NGINX_UNPRIVILEGED_VERSION=1.27-alpine

FROM alpine:${ALPINE_VERSION} AS web-build

ARG REPO_OWNER=dottox
ARG REPO_NAME=lab-videojuegos-2026
ARG REPO_REF=main
ARG WEB_BUILD_PATH=builds/web

RUN apk add --no-cache ca-certificates tar wget

WORKDIR /tmp/src

RUN wget -qO repo.tar.gz "https://codeload.github.com/${REPO_OWNER}/${REPO_NAME}/tar.gz/${REPO_REF}" \
    && mkdir repo \
    && tar -xzf repo.tar.gz -C repo --strip-components=1 \
    && test -f "repo/${WEB_BUILD_PATH}/index.html" \
    && mkdir /game \
    && cp -R "repo/${WEB_BUILD_PATH}/." /game/

FROM nginxinc/nginx-unprivileged:${NGINX_UNPRIVILEGED_VERSION} AS runtime

COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY --from=web-build /game/ /usr/share/nginx/html/

EXPOSE 8080

HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
    CMD wget -qO- http://127.0.0.1:8080/ >/dev/null || exit 1
