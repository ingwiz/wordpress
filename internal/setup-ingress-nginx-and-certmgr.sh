#!/bin/bash

set -uxeo pipefail

echo === Setting up Nginx ingress controller...

SCRIPTPATH="$( cd -- "$(dirname "$0")" >/dev/null 2>&1 ; pwd -P )"
pushd ${SCRIPTPATH} >/dev/null

# rm -rf .charts/ingress-nginx/*
# helm pull oci://cr.yandex/yc-marketplace/yandex-cloud/ingress-nginx/chart/ingress-nginx \
#    --version 4.12.1 \
#    --untar \
#    --untardir .charts/

# !!! This command !!!
# helm install ingress-nginx -n ingress-nginx --set controller.service.loadBalancerIP=$RESERVED_IP ../.charts/ingress-nginx/

helm upgrade --install \
  ingress-nginx oci://cr.yandex/yc-marketplace/yandex-cloud/ingress-nginx/chart/ingress-nginx \
  --version 4.12.1 \
  --namespace ingress-nginx \
  --create-namespace


#  ingress-nginx .charts/ingress-nginx/

# helm upgrade --install ingress-nginx ingress-nginx \
#   --repo https://kubernetes.github.io/ingress-nginx \
#   --namespace ingress-nginx \
#   --create-namespace

echo === Setting up Cert Manager...

helm upgrade --install \
  cert-manager oci://quay.io/jetstack/charts/cert-manager \
  --version v1.18.2 \
  --namespace cert-manager \
  --create-namespace \
  --set crds.enabled=true

popd >/dev/null
echo Successfully.
