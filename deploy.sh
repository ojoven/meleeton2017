#!/bin/sh
# Publish the site to https://meleeton2017.themelee.org
#
# Server: secondary (51.38.49.66). Folder: /var/www/html/Meleeton2017
# Only the static files that the page uses are sent. The PHP reservation
# backend in app/ is not published (see README.md).
set -eu
cd "$(dirname "$0")"

rsync -avz --delete \
  --include='/index.html' \
  --include='/.htaccess' \
  --include='/css/***' \
  --include='/img/***' \
  --include='/js/' \
  --include='/js/app.min.js' \
  --include='/vendor/***' \
  --include='/video/***' \
  --exclude='*' \
  ./ "${DEPLOY_TARGET:-secondary:/var/www/html/Meleeton2017/}"
