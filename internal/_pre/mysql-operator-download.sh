#!/bin/bash

set -uxeo pipefail

echo === Setting up MySQL...

SCRIPTPATH="$( cd -- "$(dirname "$0")" >/dev/null 2>&1 ; pwd -P )"

pushd ${SCRIPTPATH} >/dev/null

helm repo add mysql-operator https://mysql.github.io/mysql-operator/
helm repo update
helm pull mysql-operator/mysql-innodbcluster \
    --untar --untardir ../.charts/

popd >/dev/null
echo Successful.

echo Successful.
