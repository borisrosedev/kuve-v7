#!/bin/bash
# Continuously hits a Kubernetes Service from inside the cluster and prints
# the HTTP status code of each request live. Meant to run in one terminal
# while you separately break something (e.g. `make e2e.kill-pod` or
# `make kube.scale REPLICAS=1`) in another, to watch whether it causes
# downtime. Stop with Ctrl+C.
set -euo pipefail

NAMESPACE="default"
SERVICE="shop"
INTERVAL=0.5
LOADTEST_POD="httploop-$$"

usage() {
	cat <<EOF
Usage: $0 [-n namespace] [-s service] [-i interval]

  -n  Kubernetes namespace       (default: $NAMESPACE)
  -s  Service name to hit        (default: $SERVICE)
  -i  Seconds between requests   (default: $INTERVAL)
EOF
	exit 1
}

while getopts "n:s:i:h" opt; do
	case "$opt" in
		n) NAMESPACE="$OPTARG" ;;
		s) SERVICE="$OPTARG" ;;
		i) INTERVAL="$OPTARG" ;;
		*) usage ;;
	esac
done

cleanup() {
	kubectl delete pod "$LOADTEST_POD" -n "$NAMESPACE" --ignore-not-found --wait=false >/dev/null 2>&1 || true
}
trap cleanup EXIT INT TERM

echo "==> Boucle de requêtes contre le service '$SERVICE' (intervalle ${INTERVAL}s) — Ctrl+C pour arrêter"
kubectl run "$LOADTEST_POD" -n "$NAMESPACE" --image=curlimages/curl:8.9.1 --restart=Never --command -- sh -c "
while true; do
	code=\$(curl -s -o /dev/null -w '%{http_code}' --max-time 2 'http://$SERVICE/')
	echo \"\$(date +%T) \$code\"
	sleep $INTERVAL
done
" >/dev/null

kubectl wait --for=condition=Ready "pod/$LOADTEST_POD" -n "$NAMESPACE" --timeout=60s >/dev/null

kubectl logs -f "$LOADTEST_POD" -n "$NAMESPACE"
