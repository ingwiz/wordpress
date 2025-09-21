#!/bin/bash

set -uxeo pipefail

echo === Pulling MariaDB Helm Chart

SCRIPTPATH="$( cd -- "$(dirname "$0")" >/dev/null 2>&1 ; pwd -P )"

pushd ${SCRIPTPATH} >/dev/null

helm repo add groundhog2k https://groundhog2k.github.io/helm-charts/
helm pull groundhog2k/mariadb \
    --untar --untardir ../.charts/

popd >/dev/null
echo Successful.