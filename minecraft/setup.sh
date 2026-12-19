#!/bin/env bash

function download() {
    URL=$1
    JAR="$(curl -fsSL "$(echo "$URL" | sed 's|https://modrinth.com/mod/|https://api.modrinth.com/v2/project/|')" | jq -r '.files[0].url')"

    if [[ -z "$JAR" || "$JAR" == "null" ]]; then
        echo "Failed to resolve mod URL: $URL" >&2
        exit 1
    fi

    echo "Downloading $URL ($JAR)..."
    curl -fsSL "$JAR" -o "/staged/mods/$(basename "$JAR")"
}

mkdir -p /staged/mods

while IFS= read -r URL || [[ -n "$URL" ]]; do
    [[ -z "$URL" || "$URL" =~ ^[[:space:]]*# ]] && continue
    download "$URL"
done < /mods.list
