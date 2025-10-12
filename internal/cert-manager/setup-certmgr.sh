#!/bin/bash

set -uxeo pipefail

echo === Setting up Cert Manager...

SCRIPTPATH="$( cd -- "$(dirname "$0")" >/dev/null 2>&1 ; pwd -P )"
pushd ${SCRIPTPATH} >/dev/null
. ../includes-bash

$HELM upgrade --install \
  cert-manager oci://quay.io/jetstack/charts/cert-manager \
  --version v1.18.2 \
  --namespace cert-manager \
  --create-namespace \
  --set crds.enabled=true

$KUBECTL apply -f ./letsencrypt-cluster-issuer.yaml

popd >/dev/null
echo Successfully.
