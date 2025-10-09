#!/bin/bash

set -uxeo pipefail

echo === Setting up Nginx ingress controller...

SCRIPTPATH="$( cd -- "$(dirname "$0")" >/dev/null 2>&1 ; pwd -P )"
pushd ${SCRIPTPATH} >/dev/null
# import LOAD_BALANCER_IP
. ./includes-bash

helm upgrade --install \
  ingress-nginx oci://cr.yandex/yc-marketplace/yandex-cloud/ingress-nginx/chart/ingress-nginx \
  --version 4.12.1 \
  -n ingress-nginx --create-namespace \
  --set controller.service.loadBalancerIP=$LOAD_BALANCER_IP

echo === Setting up Cert Manager...

helm upgrade --install \
  cert-manager oci://quay.io/jetstack/charts/cert-manager \
  --version v1.18.2 \
  --namespace cert-manager \
  --create-namespace \
  --set crds.enabled=true

popd >/dev/null
echo Successfully.
