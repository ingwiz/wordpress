#!/bin/bash

set -uxeo pipefail

echo === Installing NFS Provisioner...

SCRIPTPATH="$( cd -- "$(dirname "$0")" >/dev/null 2>&1 ; pwd -P )"
pushd ${SCRIPTPATH} >/dev/null
. ../includes-bash

helm  upgrade --install nfs-provisioner nfs-subdir-external-provisioner/ \
    -n nfs-provisioner --create-namespace \
    --set nfs.server=$NFS_SERVER \
    --set nfs.path=$NFS_PATH

popd >/dev/null
echo Successfully.
