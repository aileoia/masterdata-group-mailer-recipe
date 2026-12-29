#!/bin/sh

# The gate in front of Grist is reached on the proxy network under its swarm
# service name: the stack name (the app's domain with dots turned into
# underscores) followed by the service name "gate". GRIST_URL in the
# environment overrides this.
#
# Every command of the image goes through this script, also
# 'abra app run <domain> app /abra-entrypoint.sh append', so each one sees
# the same settings.

set -o errexit

stack_name() {
    printf '%s' "$1" | tr '.' '_'
}

GRIST_URL="${GRIST_URL:-http://$(stack_name "${GRIST_DOMAIN}")_gate:8484}"
export GRIST_URL

exec group-mailer "$@"
