#!/bin/bash

set -uxeo pipefail

echo === Setting up Loki [simple] and Fluent-bit...

SCRIPTPATH="$( cd -- "$(dirname "$0")" >/dev/null 2>&1 ; pwd -P )"
pushd ${SCRIPTPATH} >/dev/null

helm repo add grafana https://grafana.github.io/helm-charts
helm repo update

REPO=loki
rm -rf $REPO
helm pull grafana/$REPO --untar \
  --version 6.40.0

REPO=fluent-bit
rm -rf $REPO
helm pull grafana/$REPO --untar \
  --version 2.6.0

popd >/dev/null
echo Successfully.
