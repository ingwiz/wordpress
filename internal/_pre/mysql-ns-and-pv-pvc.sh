#!/bin/bash

set -uxeo pipefail

echo === Encrypt secrets...

SCRIPTPATH="$( cd -- "$(dirname "$0")" >/dev/null 2>&1 ; pwd -P )"/..

pushd ${SCRIPTPATH} >/dev/null
. ./setup_infra.env

$KUBECTL create ns mysql || true

# export SOPS_AGE_KEY_FILE=$INFRA_AGE_KEY
# sops decrypt ./manifests.mysql/mysql-root-password-secret.enc.yaml \
#     | $KUBECTL apply -f -
# unset SOPS_AGE_KEY_FILE

$KUBECTL apply -f ./manifests.mysql/pv.yaml
$KUBECTL apply -f ./manifests.mysql/pvc.yaml

popd >/dev/null
echo Successfully.
