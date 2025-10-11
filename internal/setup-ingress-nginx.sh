#!/bin/bash

set -uxeo pipefail

echo === Setting up Nginx ingress controller...

SCRIPTPATH="$( cd -- "$(dirname "$0")" >/dev/null 2>&1 ; pwd -P )"
pushd ${SCRIPTPATH} >/dev/null
# import LOAD_BALANCER_IP
. ./includes-bash

$HELM upgrade --install \
  ingress-nginx oci://cr.yandex/yc-marketplace/yandex-cloud/ingress-nginx/chart/ingress-nginx \
  --version 4.12.1 \
  -n ingress-nginx --create-namespace \
  --set controller.service.loadBalancerIP=$LOAD_BALANCER_IP

popd >/dev/null
echo Successfully.
