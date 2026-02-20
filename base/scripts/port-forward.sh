#!/bin/bash
set -o errexit
set -o nounset
set -o pipefail

LISTEN_ADDR=0.0.0.0


kubectl --namespace spinnaker --address "${LISTEN_ADDR}" port-forward service/deck 9000 &
kubectl --namespace spinnaker --address "${LISTEN_ADDR}" port-forward service/gate 8084 &

sleep 3

echo "Forwarding to Spinnaker UI:  http://${LISTEN_ADDR}:9000"
echo "Forwarding to Spinnaker API: http://${LISTEN_ADDR}:8084"

wait
