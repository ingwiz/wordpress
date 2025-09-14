#!/bin/bash

set -uxeo pipefail

echo === Setting up MySQL...

SCRIPTPATH="$( cd -- "$(dirname "$0")" >/dev/null 2>&1 ; pwd -P )"

pushd ${SCRIPTPATH} >/dev/null
. ./setup_infra.env

./_pre/mysql-ns-and-pv-pvc.sh

export SOPS_AGE_KEY_FILE="${INFRA_AGE_KEY}"
helm -n mysql secrets upgrade --install mysql \
    --set credentials.root.user='root' \
    --set credentials.root.password='sakila' \
    --set credentials.root.host='%' \
    --set serverInstances=3 \
    --set routerInstances=1 \
    --set tls.useSelfSigned=true
unset SOPS_AGE_KEY_FILE


popd >/dev/null
echo Successful.
