#!/bin/env bash
set -e

mkdir -p /minecraft

rm -rf /minecraft/mods

# Load staged configuration
cp -r /staged/* /minecraft

# /minecraft is the persisted directory
cd /minecraft

exec java \
    -Xmx${MEMORY:-2G} \
    -jar /fabric-server-launch.jar \
    --nogui
