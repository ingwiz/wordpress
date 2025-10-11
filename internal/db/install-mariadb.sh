#!/bin/bash

set -uxeo pipefail

echo === MariaDB install...

SCRIPTPATH="$( cd -- "$(dirname "$0")" >/dev/null 2>&1 ; pwd -P )"
pushd ${SCRIPTPATH} >/dev/null
. ../includes-bash

# Loading WORDPRESS_DB_* vars
. <(sops decrypt ../secrets.enc/${CD_ENVIRONMENT}.wordpress-db-credentials.sops.env)

# Here we load DB_ROOT_PASS var
. <(sops decrypt ../secrets.enc/${CD_ENVIRONMENT}.mariadb-credentials.sops.env)

$HELM upgrade --install mariadb ./mariadb/ \
    -n mariadb --create-namespace \
    -f ./values.mariadb.kub36.yaml \
    --set "settings.rootPassword.value=$DB_ROOT_PASS" \
    --set "userDatabase.name.value=$WORDPRESS_DB_NAME" \
    --set "userDatabase.user.value=$WORDPRESS_DB_USER" \
    --set "userDatabase.password.value=$WORDPRESS_DB_PASSWORD"


popd >/dev/null
echo MariaDB: OK
