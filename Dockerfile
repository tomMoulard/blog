FROM debian:stable-slim

ARG HUGO_VERSION=0.172.4
# Docker BuildKit sets TARGETARCH (amd64 or arm64) to match the host.
ARG TARGETARCH

# Hugo reads the git history because config.toml sets enableGitInfo.
RUN apt-get update && \
	apt-get install -y --no-install-recommends ca-certificates git && \
	rm -rf /var/lib/apt/lists/*

ADD https://github.com/gohugoio/hugo/releases/download/v${HUGO_VERSION}/hugo_${HUGO_VERSION}_linux-${TARGETARCH}.tar.gz /tmp/hugo.tar.gz

RUN mkdir -p /hugo && \
	tar -xzf /tmp/hugo.tar.gz -C /hugo && \
	rm /tmp/hugo.tar.gz

WORKDIR /go/hugo

USER 1000

ENV HUGO_BIND="0.0.0.0" \
    HUGO_DESTINATION="public" \
    HUGO_ENV="DEV"

CMD /hugo/hugo server -D \
	--disableFastRender \
	--bind 0.0.0.0 \
	--baseURL http://localhost:1313/ \
	--noHTTPCache \
	--templateMetrics \
	--ignoreCache
