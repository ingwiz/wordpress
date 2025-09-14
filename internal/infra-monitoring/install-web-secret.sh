#!/bin/bash

set -uxeo pipefail

echo === Setting up web-secret for monitoring...
# Name auth is mandatory, don't change it!
secret_file=./auth

SCRIPTPATH="$( cd -- "$(dirname "$0")" >/dev/null 2>&1 ; pwd -P )"
pushd ${SCRIPTPATH} >/dev/null

sops encrypt ../secrets/monitoring-web-secret.env > monitoring-web-secret.enc.env

. <(sops decrypt monitoring-web-secret.enc.env)

htpasswd -bc $secret_file $LOGIN "$PASSWORD"

kubectl -n monitoring create secret generic web-secret --from-file=$secret_file

popd >/dev/null
echo set up web-secret: successfully.
