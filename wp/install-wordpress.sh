#!/bin/bash

set -uxeo pipefail

echo === Installing NFS Provisioner...

SCRIPTPATH="$( cd -- "$(dirname "$0")" >/dev/null 2>&1 ; pwd -P )"
pushd ${SCRIPTPATH} >/dev/null
. ../internal/includes-bash

export KUBECONFIG=${APP_SA_KUBE_CONF}
helm --debug upgrade --install wordpress wp-helm-chart/ \
    --namespace wordpress \
    -f ${CD_ENVIRONMENT}.values.wordpress.kub36.yaml \
    --set serviceAccount.name=$APP_SA \
    --set wp_db_secret_name=$APP_DB_SECRET

popd >/dev/null
echo Successfully.
