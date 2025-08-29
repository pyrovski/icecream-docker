# Use the official Ubuntu 24.04 LTS as a base image
FROM ubuntu:24.04

LABEL maintainer="Peter Bailey <peter.eldridge.bailey@gmail.com>"

# Set the DEBIAN_FRONTEND to noninteractive to avoid prompts during installation
ENV DEBIAN_FRONTEND=noninteractive

# Update package lists, install icecc and build-essential, then clean up
# build-essential is needed for the scheduler to create compiler environments
RUN apt-get update && \
    apt-get install -y icecc build-essential && \
    rm -rf /var/lib/apt/lists/*

RUN chown icecc:icecc /var/cache/icecc

# Expose the standard Icecream scheduler ports
# 10245 is for client connections
# 8765 is for the web monitor
EXPOSE 10245
EXPOSE 8765

ENV SCHEDULER_HOST "0.0.0.0"

# The command to run when the container starts.
# This starts the iceccd daemon in the background, then uses tail
# to keep the container running in the foreground.
CMD /usr/sbin/iceccd -v -v -v -d -l /tmp/iceccd.log -s ${SCHEDULER_HOST} -u icecc -b /var/cache/icecc && tail -f /tmp/iceccd.log 
