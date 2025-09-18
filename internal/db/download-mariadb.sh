#!/bin/bash

set -uxeo pipefail

echo === Setting up MariaDB ...

SCRIPTPATH="$( cd -- "$(dirname "$0")" >/dev/null 2>&1 ; pwd -P )"
pushd ${SCRIPTPATH} >/dev/null

helm repo add groundhog2k https://groundhog2k.github.io/helm-charts/
helm repo update

REPO=mariadb
rm -rf $REPO
helm pull groundhog2k/$REPO --untar \
  --version 4.4.2

popd >/dev/null
echo Successfully.
