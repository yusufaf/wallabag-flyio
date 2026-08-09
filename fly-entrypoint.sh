#!/bin/sh
# Runs before upstream's entrypoint, then hands off to it.
#
# Fly mounts the volume at /var/www/wallabag/data owned by root:root, but
# wallabag runs as `nobody`. Upstream's entrypoint only creates and chowns
# data/db, and data/images is the symlink target for web/assets/images (see
# Dockerfile), so both directories are created and chowned here.
#
# Idempotent: this runs on every boot, not just the first.
set -e

mkdir -p /var/www/wallabag/data/db /var/www/wallabag/data/images
chown -R nobody:nobody /var/www/wallabag/data

exec /entrypoint.sh "$@"
