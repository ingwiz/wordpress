#!/bin/bash

set -uxeo pipefail

echo === Installing Wordpress ...

SCRIPTPATH="$( cd -- "$(dirname "$0")" >/dev/null 2>&1 ; pwd -P )"
pushd ${SCRIPTPATH} >/dev/null
. ../internal/includes-bash

wordpress_admin_secret_name=wordpress-admin-secret

echo "
For cleaning Database use the next command:
    wp db reset --yes
"

export KUBECONFIG=${APP_SA_KUBE_CONF}

# kubectl -n wordpress delete secret $wordpress_admin_secret_name || true

# kubectl -n wordpress create secret generic $wordpress_admin_secret_name \
#     --from-env-file=<(cat<<EOF
# WORDPRESS_ADMIN_USER=$WORDPRESS_ADMIN_USER
# WORDPRESS_ADMIN_PASSWORD=$WORDPRESS_ADMIN_PASSWORD
# WORDPRESS_ADMIN_EMAIL=$WORDPRESS_ADMIN_EMAIL
# EOF
# )

if [ -z "${WORDPRESS_ADMIN_PASSWORD-}" ]; then
    echo You must specify WORDPRESS_ADMIN_PASSWORD var >&2
    exit 1
fi

helm --debug upgrade --install wordpress wp-helm-chart/ \
    --namespace wordpress \
    -f ${CD_ENVIRONMENT}.values.wordpress.kub36.yaml \
    --set serviceAccount.name=$APP_SA \
    --set wp_db_secret_name=$APP_DB_SECRET \
    --set wordpress_admin_secret_name=$wordpress_admin_secret_name \
    --set wordpress.adminUser=$WORDPRESS_ADMIN_USER \
    --set wordpress.adminPassword=$WORDPRESS_ADMIN_PASSWORD \
    --set wordpress.adminEmail=$WORDPRESS_ADMIN_EMAIL

popd >/dev/null
echo Successfully.
