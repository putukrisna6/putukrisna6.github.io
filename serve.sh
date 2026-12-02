#!/usr/bin/env sh
# Preview the site locally with Docker (no Ruby install needed).
#
#   ./serve.sh          serve at http://localhost:4000 and rebuild on save
#   ./serve.sh build    build once into _site/ and exit
#
# Gems are cached in a Docker volume, so only the first run is slow.
set -e
cd "$(dirname "$0")"

if [ "$1" = "build" ]; then
  CMD="bundle exec jekyll build"
  PORTS=""
else
  CMD="bundle exec jekyll serve --host 0.0.0.0 --livereload --force_polling"
  PORTS="-p 4000:4000 -p 35729:35729"
fi

TTY=""
[ -t 0 ] && TTY="-it"

docker run --rm $TTY $PORTS \
  -v "$PWD":/srv/site \
  -v putukrisna6-site-gems:/usr/local/bundle \
  -w /srv/site \
  -e JEKYLL_ENV=development \
  -e PAGES_REPO_NWO=putukrisna6/putukrisna6.github.io \
  ruby:3.3 \
  sh -c "bundle check >/dev/null 2>&1 || bundle install; $CMD"
