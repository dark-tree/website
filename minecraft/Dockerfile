FROM debian:trixie-slim

ENV DEBIAN_FRONTEND=noninteractive

ARG MMM_VERSION=2.0.12
ARG FABRIC_INSTALLER_VERSION=1.1.2
ARG MINECRAFT
ARG FABRIC_LOADER

RUN apt-get update && apt-get install -y --no-install-recommends \
    openjdk-25-jre-headless \
    curl \
    ca-certificates \
    unzip \
    jq \
    && rm -rf /var/lib/apt/lists/*

# Fabric installer
RUN curl -fsSL "https://maven.fabricmc.net/net/fabricmc/fabric-installer/${FABRIC_INSTALLER_VERSION}/fabric-installer-${FABRIC_INSTALLER_VERSION}.jar" \
    -o /tmp/fabric-installer.jar

# Install Minecraft + Fabric
RUN test -n "$MINECRAFT" && test -n "$FABRIC_LOADER" && java -jar /tmp/fabric-installer.jar server \
    -dir / \
    -mcversion "$MINECRAFT" \
    -loader "$FABRIC_LOADER" \
    -downloadMinecraft

RUN rm /tmp/fabric-installer.jar

# Install declared mods
COPY mods.list /mods.list
COPY setup.sh /setup.sh
RUN chmod +x /setup.sh && /setup.sh && rm /setup.sh

# Only stages them, we override the actual configs in entrypoint
COPY server.properties /server.properties
COPY config /config

COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

EXPOSE 25565

ENTRYPOINT ["/entrypoint.sh"]
