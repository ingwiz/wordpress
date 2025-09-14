#!/bin/bash

set -uxeo pipefail

# echo === Setting up grafana-operator helm chart...

# helm upgrade -i grafana-operator \
#     -n grafana-operator --create-namespace \
#     oci://ghcr.io/grafana/helm-charts/grafana-operator \
#     --version v5.19.0

# echo grafana-operator: OK

echo === Setting up kube-prometheus-stack helm chart...

SCRIPTPATH="$( cd -- "$(dirname "$0")" >/dev/null 2>&1 ; pwd -P )"
pushd ${SCRIPTPATH} >/dev/null

sops encrypt ../secrets/monitoring-grafana-secret.env > monitoring-grafana-secret.enc.env

. <(sops decrypt monitoring-grafana-secret.enc.env)

helm --debug upgrade --install kube-prometheus-stack \
    -n monitoring --create-namespace \
    -f values.alertmanager.prometheus-stack.kub36.yaml \
    -f values.grafana.prometheus-stack.kub36.yaml \
    -f values.prometheus.prometheus-stack.kub36.yaml \
    --set grafana.adminUser=$LOGIN \
    --set grafana.adminPassword="$PASSWORD" \
    ./kube-prometheus-stack/

popd >/dev/null
echo kube-prometheus-stack: OK
