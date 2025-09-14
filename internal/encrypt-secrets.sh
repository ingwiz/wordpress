#!/bin/bash

set -uxeo pipefail

echo === Encrypt secrets...

SCRIPTPATH="$( cd -- "$(dirname "$0")" >/dev/null 2>&1 ; pwd -P )"

pushd ${SCRIPTPATH} >/dev/null
. ./setup_infra.env

AGE_PUBKEY=$(age-keygen -y $INFRA_AGE_KEY)
# sops encrypt --encrypted-suffix 'password' ./secrets/mysql-cfg.yaml \
#     --age $AGE_PUBKEY \
#     > ./secrets.enc/mysql-cfg.enc.yaml

# sops encrypt --age $AGE_PUBKEY \
#     --encrypted-suffix 'data' \
#     ./secrets/mysql-root-password-secret.yaml \
#     > ./manifests.mysql/mysql-root-password-secret.enc.yaml

sops encrypt --age $AGE_PUBKEY \
    ./secrets/mysql-root-password.yaml \
    > ./.charts/mysql-root-password.enc.yaml

popd >/dev/null
echo Successfully.
