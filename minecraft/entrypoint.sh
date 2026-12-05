#!/bin/env bash
set -e

mkdir -p /minecraft

# Accept Minecraft EULA
echo "eula=true" > /minecraft/eula.txt

# Fabric looks for the Miencraft JAR in the cwd, but its in root
echo "serverJar=/server.jar" > /minecraft/fabric-server-launcher.properties

# Load configs
cp /server.properties /minecraft/server.properties
cp -r /config /minecraft/config

# /minecraft is the persisted directory
cd /minecraft

exec java \
    -Xmx${MEMORY:-2G} \
    -Dfabric.modsFolder=/mods \
    -jar /fabric-server-launch.jar \
    nogui
