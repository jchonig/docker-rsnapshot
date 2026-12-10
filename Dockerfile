FROM lsiobase/alpine:3.22@sha256:d3b03222aee89bbc4bb2cc59ccf16e2ab96cab098fce783104e110c27817c1eb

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

