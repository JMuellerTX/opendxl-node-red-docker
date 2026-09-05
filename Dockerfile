FROM nodered/node-red:4.1.14-22

USER root

# User configuration directory volume
VOLUME ["/data"]

# Configure Python environment (python3, openssl and bash are part of the
# base image)
RUN apk add --no-cache py3-pip

COPY startup /startup

# Ensure script is executable
RUN chmod +x /startup/startup.sh

USER node-red

ENTRYPOINT ["/startup/startup.sh"]
