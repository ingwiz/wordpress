#!/bin/bash

set -uxeo pipefail

echo === MariaDB install...

SCRIPTPATH="$( cd -- "$(dirname "$0")" >/dev/null 2>&1 ; pwd -P )"
pushd ${SCRIPTPATH} >/dev/null

sops encrypt ../secrets/mariadb-credentials.env > ./mariadb-credentials.enc.env

. <(sops decrypt ./mariadb-credentials.enc.env)

helm  upgrade --install mariadb ./mariadb/ \
    -n mariadb --create-namespace \
    -f ./values.mariadb.kub36.yaml \
    --set "settings.rootPassword.value=$DB_ROOT_PASS"

popd >/dev/null
echo MariaDB: OK
