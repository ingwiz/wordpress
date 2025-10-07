
set -uxeo pipefail

echo === Updating Wordpress Secrets...

SCRIPTPATH="$( cd -- "$(dirname "$0")" >/dev/null 2>&1 ; pwd -P )"
pushd ${SCRIPTPATH} >/dev/null

kubectl create namespace wordpress || true

kubectl create secret generic wordpress-db-secret \
    --from-env-file=<(sops decrypt ../internal/secrets.enc/wordpress-db-credentials.sops.env) \
    --namespace wordpress \
    --save-config \
    --dry-run=client \
    -o yaml \
    | kubectl apply -f -

popd >/dev/null
echo Successful