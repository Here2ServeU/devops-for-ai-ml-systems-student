#!/usr/bin/env bash
# Ship the bakery: check it, pack it, send it. Go back if it fails.
set -euo pipefail
cd "$(dirname "$0")"
VERSION=$(cat VERSION)
CLUSTER="kubectl --context kind-bakery"

echo "== 1. Check"
bash check.sh
echo "== 2. Pack version $VERSION"
docker build -q -t "shop:$VERSION" .
echo "== 3. Send it"
kind load docker-image "shop:$VERSION" --name bakery
$CLUSTER set image deployment/shop "shop=shop:$VERSION"
if $CLUSTER rollout status deployment/shop --timeout=60s; then
  echo "SHIPPED version $VERSION"
else
  $CLUSTER rollout undo deployment/shop
  echo "Version $VERSION did not start. WENT BACK to the old one."
  exit 1
fi
