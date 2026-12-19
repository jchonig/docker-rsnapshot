FROM lsiobase/alpine:3.25@sha256:3f24289803ab07ed1a6326031e1580dd8ee3770b0f4731d3b75e3549805202fa

ENV \
	TZ=UTC \
	PUID= \
        PGID=

# Set up
RUN \
    echo "*** Upgrade base image packages ****" && \
    apk upgrade --no-cache && \
    echo "*** Install required packages ****" && \
    apk add --no-cache \
        inotify-tools \
        logrotate \
        openssh-client \
        rsnapshot

# Add configuration files
COPY --chmod=u=rwX,go=rX root /

VOLUME ["/config", "/backup"]

