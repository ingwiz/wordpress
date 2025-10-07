#!/bin/bash
# https://github.com/kubernetes-sigs/nfs-subdir-external-provisioner/blob/master/charts/nfs-subdir-external-provisioner/README.md

set -uxeo pipefail

echo === Downloadnig NFS External Provisioner ...

SCRIPTPATH="$( cd -- "$(dirname "$0")" >/dev/null 2>&1 ; pwd -P )"
pushd ${SCRIPTPATH} >/dev/null

helm repo add nfs-subdir-external-provisioner https://kubernetes-sigs.github.io/nfs-subdir-external-provisioner/
helm repo update

helm pull nfs-subdir-external-provisioner/nfs-subdir-external-provisioner \
  --untar \
  --version 4.0.18

popd >/dev/null
echo Successfully.
