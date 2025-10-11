#!/bin/bash

set -uxeo pipefail

echo === Setting up web-secret for monitoring...

SCRIPTPATH="$( cd -- "$(dirname "$0")" >/dev/null 2>&1 ; pwd -P )"
pushd ${SCRIPTPATH} >/dev/null
. ../includes-bash

. <(sops decrypt ../secrets.enc/${CD_ENVIRONMENT}.monitoring-web-secret.sops.env)

# Name auth is mandatory, don't change it!
secret_file=../secrets.enc/auth

htpasswd -bc $secret_file $LOGIN "$PASSWORD"

$KUBECTL create ns monitoring || true
$KUBECTL -n monitoring create secret generic web-secret --from-file=$secret_file

echo set up web-secret: successfully.


echo === Setting up kube-prometheus-stack helm chart...

. <(sops decrypt ../secrets.enc/${CD_ENVIRONMENT}.monitoring-grafana-secret.sops.env)

$HELM --debug upgrade --install kube-prometheus-stack \
    -n monitoring --create-namespace \
    -f ${CD_ENVIRONMENT}.values.alertmanager.prometheus-stack.kub36.yaml \
    -f ${CD_ENVIRONMENT}.values.grafana.prometheus-stack.kub36.yaml \
    -f ${CD_ENVIRONMENT}.values.prometheus.prometheus-stack.kub36.yaml \
    --set grafana.adminUser=$LOGIN \
    --set grafana.adminPassword="$PASSWORD" \
    ./kube-prometheus-stack/

popd >/dev/null
echo kube-prometheus-stack: OK
