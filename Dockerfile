# wallabag for Fly.io.
#
# This is a thin wrapper around the official image. It exists for exactly one
# reason: a Fly Machine can mount only ONE volume, but wallabag wants two paths
# to survive restarts —
#
#   /var/www/wallabag/data                (the SQLite database)
#   /var/www/wallabag/web/assets/images   (downloaded article images)
#
# The volume is mounted on data/, and the images directory is replaced with a
# symlink into it, so one volume covers both.
#
# `rm -rf` before `ln -s` is required: linking against an existing directory
# would create the link *inside* it. nginx follows symlinks out of the webroot
# by default (disable_symlinks is off), so serving through the link is fine.

FROM wallabag/wallabag:2.6.14

COPY fly-entrypoint.sh /fly-entrypoint.sh

RUN set -ex \
 && chmod +x /fly-entrypoint.sh \
 && rm -rf /var/www/wallabag/web/assets/images \
 && ln -s /var/www/wallabag/data/images /var/www/wallabag/web/assets/images

ENTRYPOINT ["/fly-entrypoint.sh"]
CMD ["wallabag"]
