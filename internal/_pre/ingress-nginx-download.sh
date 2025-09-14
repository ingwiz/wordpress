#!/bin/bash

set -uxeo pipefail

SCRIPTPATH="$( cd -- "$(dirname "$0")" >/dev/null 2>&1 ; pwd -P )"
pushd ${SCRIPTPATH} >/dev/null

echo === Install Cert-manager

helm repo add ingress-nginx https://kubernetes.github.io/ingress-nginx
helm repo update
helm  pull --debug ingress-nginx/ingress-nginx \
    --untar --untardir ../.charts/

# helm install ingress-nginx -n ingress-nginx --set controller.service.loadBalancerIP=84.201.175.45 ../.charts/ingress-nginx/

popd >/dev/null
echo Successful.