FROM lsiobase/alpine:3.25@sha256:9cf9f19db4a616d51a55899584f19932464f5c9323b315041dea25427f2848cd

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

