#!/bin/bash
set -e

OPTIONS=/data/options.json
opt() { jq -r --arg k "$1" '.[$k] // empty' "$OPTIONS"; }

API_PASSWORD="$(opt api_password)"
if [ -z "$API_PASSWORD" ]; then
    echo "ERRORE: imposta api_password nella scheda Configurazione." >&2
    exit 1
fi
export API_PASSWORD
export PORT=7860

ADMIN_PASSWORD="$(opt admin_password)"
if [ -n "$ADMIN_PASSWORD" ]; then export ADMIN_PASSWORD; fi

WARP_LICENSE_KEY="$(opt warp_license_key)"
if [ -n "$WARP_LICENSE_KEY" ]; then export WARP_LICENSE_KEY; fi

DISABLE_HOME_PAGE="$(opt disable_home_page)"
export DISABLE_HOME_PAGE="${DISABLE_HOME_PAGE:-false}"

exec /bin/bash /app/entrypoint.sh
