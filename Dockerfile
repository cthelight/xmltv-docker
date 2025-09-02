FROM debian:13-slim

# Allow multi-arch builds to target different supercronic binaries
ARG TARGETARCH

# Install relevant packages
# Default to running daily
ENV CRON_SCHEDULE="0 0 * * *"
ENV XMLTV_CONF_FILE="/config/xmltv.conf"
ENV XMLTV_OUTPUT_LOC="/out/tv.xml"
ENV XMLTV_SYNC_DAYS=14

# User can fully override the default if they want
ENV XMLTV_CMD="NOT_SPECIFIED"

##########################
# Setup supercronic data
##########################

# Need to use bash here for fancier expansion support
SHELL ["/bin/bash", "-o", "pipefail", "-c"]

RUN apt-get update
RUN apt-get -y install ca-certificates curl gpg xmltv

# Latest releases available at https://github.com/aptible/supercronic/releases
ENV SUPERCRONIC_URL=https://github.com/aptible/supercronic/releases/download/v0.2.34/supercronic-linux-amd64 \
    SUPERCRONIC_SHA1SUM=e8631edc1775000d119b70fd40339a7238eece14 \
    SUPERCRONIC=supercronic-linux-amd64

RUN curl -fsSLO "$SUPERCRONIC_URL" \
 && echo "${SUPERCRONIC_SHA1SUM}  ${SUPERCRONIC}" | sha1sum -c - \
 && chmod +x "$SUPERCRONIC" \
 && mv "$SUPERCRONIC" "/usr/local/bin/${SUPERCRONIC}" \
 && ln -s "/usr/local/bin/${SUPERCRONIC}" /usr/local/bin/supercronic



# Setup start script
COPY ./start.sh /usr/bin/start.sh
RUN chmod a+x /usr/bin/start.sh

# XMLTV tries to make .xmltv in either HOME or in the local dir.
# Override both and make it world writable
WORKDIR /workspace
ENV HOME=/workspace
RUN chmod a+rw .


# Go
ENTRYPOINT ["/usr/bin/start.sh"]
