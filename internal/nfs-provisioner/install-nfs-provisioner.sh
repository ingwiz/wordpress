#!/bin/bash

set -uxeo pipefail

echo === Installing NFS Provisioner...

SCRIPTPATH="$( cd -- "$(dirname "$0")" >/dev/null 2>&1 ; pwd -P )"
pushd ${SCRIPTPATH} >/dev/null
. ../includes-bash

$HELM upgrade --install nfs-provisioner nfs-subdir-external-provisioner/ \
    -n nfs-provisioner --create-namespace \
    --set nfs.server=$NFS_SERVER \
    --set nfs.path=$NFS_PATH

# The storageClass.reclaimPolicy=Retain option retains folder on the NFS server intact
# New pvc will have new ID, so it's better to rename the folder to archive-*
# (or use parameters.pathPattern in the StorageClass manifest https://github.com/kubernetes-sigs/nfs-subdir-external-provisioner)
#    --set storageClass.reclaimPolicy=Retain

popd >/dev/null
echo Successfully.
