#!/bin/bash

set -uxeo pipefail

echo === Installing NFS Provisioner...

SCRIPTPATH="$( cd -- "$(dirname "$0")" >/dev/null 2>&1 ; pwd -P )"
pushd ${SCRIPTPATH} >/dev/null

helm --debug upgrade --install wordpress wp-helm-chart/ \
    -n wordpress --create-namespace \
    -f values.wordpress.kub36.yaml

popd >/dev/null
echo Successfully.
