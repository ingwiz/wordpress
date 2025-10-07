#!/bin/bash

set -uxeo pipefail

echo === Installing NFS Provisioner...

SCRIPTPATH="$( cd -- "$(dirname "$0")" >/dev/null 2>&1 ; pwd -P )"
pushd ${SCRIPTPATH} >/dev/null

helm  upgrade --install nfs-provisioner nfs-subdir-external-provisioner/ \
    -n nfs-provisioner --create-namespace \
    --set nfs.server=10.128.0.28 \
    --set nfs.path=/nfs-storage

popd >/dev/null
echo Successfully.
