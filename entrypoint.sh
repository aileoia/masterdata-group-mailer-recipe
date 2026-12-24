#!/bin/sh

# Directus is reached on the proxy network under its swarm service name: the
# stack name (the app's domain with dots turned into underscores) followed by
# the service name "app". DIRECTUS_URL in the env file overrides this.
#
# Every command of the image goes through this script, also
# 'abra app run <domain> app /abra-entrypoint.sh append', so each one sees
# the same settings.

set -o errexit

stack_name() {
    printf '%s' "$1" | tr '.' '_'
}

DIRECTUS_URL="${DIRECTUS_URL:-http://$(stack_name "${DIRECTUS_DOMAIN}")_app:8055}"
export DIRECTUS_URL

exec group-mailer "$@"
