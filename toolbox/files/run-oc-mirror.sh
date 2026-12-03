#!/usr/bin/env bash
set -euo pipefail

MAX_ATTEMPTS=3
SLEEP_SECONDS=15

for attempt in $(seq 1 "${MAX_ATTEMPTS}"); do
  echo "=== oc-mirror attempt ${attempt}/${MAX_ATTEMPTS} ==="
  if /usr/local/bin/oc-mirror --v2 \
    --authfile=/root/pull-secret-4-oc-mirror.json \
    --dest-tls-verify=false \
    --parallel-images=2 \
    --config=/root/image-set-configuration.yaml \
    --workspace=file:///root/mirror-workplace \
    "docker://$1:8443"; then
    echo "oc-mirror completed successfully on attempt ${attempt}"
    exit 0
  fi

  if [ "${attempt}" -lt "${MAX_ATTEMPTS}" ]; then
    echo "Attempt ${attempt} failed, retrying in ${SLEEP_SECONDS}s..." >&2
    sleep "${SLEEP_SECONDS}"
  fi
done

echo "oc-mirror failed after ${MAX_ATTEMPTS} attempts" >&2
exit 1