#!/bin/bash
set -e

FQDN="$(hostname -f 2>/dev/null || true)"
IPA_SERVER="ipa.edge.local"

wait_for_ipa() {
  for i in {1..30}; do
    if getent hosts "$IPA_SERVER" >/dev/null 2>&1 && curl -skf "https://${IPA_SERVER}/ipa/ui/" >/dev/null 2>&1; then
      return 0
    fi
    echo "Waiting for FreeIPA (${IPA_SERVER})... (${i}/30)"
    sleep 2
  done
  return 1
}

if [ ! -f /etc/ipa/default.conf ]; then
  if wait_for_ipa; then
    echo "Enrolling $(hostname) (${FQDN}) with FreeIPA..."
    ipa-client-install -U \
      --server="${IPA_SERVER}" \
      --domain=edge.local \
      --realm=EDGE.LOCAL \
      --mkhomedir \
      --hostname="${FQDN}" \
      --principal=admin \
      --password='ChangeMeNow123!' || echo "Enrollment failed; will try again next start."
  else
    echo "FreeIPA not ready; skipping enrollment for now."
  fi
fi

echo "Starting main process: $*"
exec "$@"