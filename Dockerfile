FROM lsiobase/alpine:3.25@sha256:3f1d597150299705ef72686fc43af871f5116b17d24ab1a649fcd55b1f3b6649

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

