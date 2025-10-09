#!/bin/bash

set -uxeo pipefail

echo === Encrypt secrets...

SECRETS="
    mariadb-credentials.env
    monitoring-grafana-secret.env
    monitoring-web-secret.env
    wordpress-db-credentials.env
"

SCRIPTPATH="$( cd -- "$(dirname "$0")" >/dev/null 2>&1 ; pwd -P )"
pushd ${SCRIPTPATH} >/dev/null
. ./includes-bash

ENCRYPT="sops --config ./.sops.yml encrypt"

rm -f ./secrets.enc/${CD_ENVIRONMENT}.*

for s in $SECRETS; do
    secret=${CD_ENVIRONMENT}.$s
    new_filename=${secret%.*}.sops.${secret/*.}
    src=./secrets/$secret
    dst=./secrets.enc/$new_filename
    echo "$src -> $dst"
    $ENCRYPT $src > $dst
done

popd >/dev/null
echo Successfully.
