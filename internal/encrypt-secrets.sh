#!/bin/bash

set -uxeo pipefail

SCRIPTPATH="$( cd -- "$(dirname "$0")" >/dev/null 2>&1 ; pwd -P )"
pushd ${SCRIPTPATH} >/dev/null
. ./includes-bash

SECRETS="
    gitlab-project-api-token.env
    ${CD_ENVIRONMENT}.mariadb-credentials.env
    ${CD_ENVIRONMENT}.monitoring-grafana-secret.env
    ${CD_ENVIRONMENT}.monitoring-web-secret.env
    ${CD_ENVIRONMENT}.wordpress-db-credentials.env
"

echo === Encrypt secrets...

ENCRYPT="sops --config ./.sops.yml encrypt"

# rm -f ./secrets.enc/${CD_ENVIRONMENT}.*

for secret in $SECRETS; do
    new_filename=${secret%.*}.sops.${secret/*.}
    src=./secrets/$secret
    dst=./secrets.enc/$new_filename
    echo "$src -> $dst"
    $ENCRYPT $src > $dst
done

popd >/dev/null
echo Successfully.
