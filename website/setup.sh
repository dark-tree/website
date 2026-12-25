#!/bin/env bash
set -e

# A bit of a hack if we get too many of those maybe put the whole file in the repo
echo "ServerName darktree.net" >> /etc/apache2/apache2.conf

a2enmod rewrite ssl headers proxy proxy_http

# Get rid of the default site
a2dissite 000-default.conf

# Enable the HTTP site
a2ensite forgejo.conf
a2ensite darktree.conf

pushd starward

  ./build.sh -x || exit 1
  mkdir ./build/deploy

  TARGET="/var/www/html/error"
  mkdir "$TARGET"

  cp build/main.js "$TARGET/main.js"
  cp build/main.wasm "$TARGET/main.wasm"
  cp build/main.data "$TARGET/main.data"
  cp build/index.html "$TARGET/index.html"
  cp loading.gif "$TARGETy/loading.gif"

popd
rm -rf ./starward

chmod +x /entrypoint.sh
