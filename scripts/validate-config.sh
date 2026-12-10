#!/usr/bin/env sh
set -eu

STRICT=0
if [ "${1:-}" = "--strict" ]; then
  STRICT=1
fi

if [ -f .env ]; then
  set -a
  . ./.env
  set +a
fi

STACK_NAME="${STACK_NAME:-vion}"
BASE_DOMAIN="${BASE_DOMAIN:-vion.test}"
LAN_IP="${LAN_IP:-127.0.0.1}"
HTTP_PORT="${HTTP_PORT:-80}"
REGISTRY_HOST="${REGISTRY_HOST:-registry.${BASE_DOMAIN}}"
REGISTRY_PORT="${REGISTRY_PORT:-${HTTP_PORT}}"
REGISTRY_ENDPOINT="${REGISTRY_ENDPOINT:-${REGISTRY_HOST}:${REGISTRY_PORT}}"
TRAEFIK_HOST="${TRAEFIK_HOST:-traefik.${BASE_DOMAIN}}"
JENKINS_HOST="${JENKINS_HOST:-jenkins.${BASE_DOMAIN}}"
GRAFANA_HOST="${GRAFANA_HOST:-grafana.${BASE_DOMAIN}}"
CADVISOR_HOST="${CADVISOR_HOST:-cadvisor.${BASE_DOMAIN}}"
GRAFANA_ADMIN_USER="${GRAFANA_ADMIN_USER:-admin}"
GRAFANA_ADMIN_PASSWORD="${GRAFANA_ADMIN_PASSWORD:-admin}"

case "$LAN_IP" in
  *.*.*.*) ;;
  *)
    echo "ERROR: LAN_IP must be an IPv4 address reachable by LAN clients." >&2
    exit 1
    ;;
esac

if [ "$GRAFANA_ADMIN_USER" = "admin" ] && [ "$GRAFANA_ADMIN_PASSWORD" = "admin" ]; then
  echo "WARNING: Grafana is using the default admin/admin credentials."
fi

FAILED=0

warn_or_fail() {
  echo "WARNING: $1" >&2
  FAILED=1
}

if command -v getent >/dev/null 2>&1; then
  if ! getent hosts "$REGISTRY_HOST" >/dev/null 2>&1; then
    warn_or_fail "$REGISTRY_HOST does not resolve on this machine. Docker push/pull will fail until DNS or /etc/hosts points it at the platform host."
  fi
else
  echo "WARNING: getent is not available; skipping host DNS check for $REGISTRY_HOST." >&2
fi

if command -v docker >/dev/null 2>&1 && docker info >/tmp/vion-docker-info.$$ 2>/dev/null; then
  if ! grep -A50 'Insecure Registries:' /tmp/vion-docker-info.$$ | grep -F "  ${REGISTRY_ENDPOINT}" >/dev/null 2>&1; then
    warn_or_fail "Docker daemon is not configured with insecure registry ${REGISTRY_ENDPOINT}. Docker will try HTTPS and fail against the LAN HTTP registry."
  fi
  rm -f /tmp/vion-docker-info.$$
else
  echo "WARNING: Docker daemon is not reachable; skipping insecure-registry check." >&2
fi

if [ "$LAN_IP" = "127.0.0.1" ]; then
  echo "WARNING: LAN_IP is 127.0.0.1. That is fine for single-machine testing, but LAN clients need the platform host's reachable LAN IP." >&2
fi

cat <<EOF
Vion platform configuration

Stack: ${STACK_NAME}
Base domain: ${BASE_DOMAIN}
LAN IP for wildcard DNS: ${LAN_IP}

Access URLs:
  Traefik:  http://${TRAEFIK_HOST}
  Jenkins:  http://${JENKINS_HOST}
  Grafana:  http://${GRAFANA_HOST}
  cAdvisor: http://${CADVISOR_HOST}
  Registry: http://${REGISTRY_HOST}/v2/

Docker registry endpoint:
  ${REGISTRY_ENDPOINT}

Configure every Docker daemon that pushes or pulls images from this LAN registry with:
{
  "insecure-registries": ["${REGISTRY_ENDPOINT}"]
}

For single-machine testing without wildcard DNS, add a hosts entry that points the registry name at this machine, for example:
  127.0.0.1 ${REGISTRY_HOST}
EOF

if [ "$STRICT" -eq 1 ] && [ "$FAILED" -ne 0 ]; then
  echo
  echo "Strict validation failed. Fix the warnings above before using Docker push/pull with ${REGISTRY_ENDPOINT}." >&2
  exit 1
fi
