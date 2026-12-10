FROM lsiobase/alpine:3.25@sha256:76d42714c745a8f4c6592ca6f714bb82978488f57801219d264ff060b2a137c7

ENV \
	TZ=UTC \
	PUID= \
        PGID= \
        DOCKER_MODS=linuxserver/mods:universal-cron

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

