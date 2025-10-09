#!/bin/bash

set -uxeo pipefail

echo === Prepare Infrastructure for our Application ...

SCRIPTPATH="$( cd -- "$(dirname "$0")" >/dev/null 2>&1 ; pwd -P )"
pushd ${SCRIPTPATH} >/dev/null
. ../includes-bash
echo CD Environment: $CD_ENVIRONMENT

# check if $KUBECTL works
$KUBECTL get ns > /dev/null

kubectl_update ns $APP_NS 
# sa
kubectl_update --namespace=$APP_NS sa $APP_SA

kubectl_update rolebinding $APP_SA-edit \
    --clusterrole=edit \
    --serviceaccount=${APP_NS}:${APP_SA} \
    --namespace=$APP_NS

kubectl_update secret generic $APP_DB_SECRET \
    --namespace $APP_NS \
    --from-env-file=<(sops decrypt ../secrets.enc/${CD_ENVIRONMENT}.wordpress-db-credentials.sops.env)

popd >/dev/null
echo Successful.
