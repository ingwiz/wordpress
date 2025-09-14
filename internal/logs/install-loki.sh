#!/bin/bash

set -uxeo pipefail

echo === Setting up loki...

SCRIPTPATH="$( cd -- "$(dirname "$0")" >/dev/null 2>&1 ; pwd -P )"
pushd ${SCRIPTPATH} >/dev/null

helm  upgrade --install loki -f values.loki-single-binary.kub36.yaml loki/ \
    -n loki --create-namespace

popd >/dev/null
echo Successfully.
