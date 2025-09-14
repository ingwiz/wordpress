#!/bin/bash

set -uxeo pipefail

echo === Setting up MySQL...

SCRIPTPATH="$( cd -- "$(dirname "$0")" >/dev/null 2>&1 ; pwd -P )"

pushd ${SCRIPTPATH} >/dev/null
. ./setup_infra.env

./_pre/mysql-ns-and-pv-pvc.sh

export SOPS_AGE_KEY_FILE="${INFRA_AGE_KEY}"
helm -n mysql secrets upgrade --install mysql \
    -f ./.charts/mysql-root-password.enc.yaml \
    -f ./.charts/values.mysql.kub36.yaml \
    ./.charts/mysql
unset SOPS_AGE_KEY_FILE


popd >/dev/null
echo Successful.
