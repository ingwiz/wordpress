#!/bin/bash

set -uxeo pipefail

echo === Setting up loki-stack [loki + fluent-bit]...

SCRIPTPATH="$( cd -- "$(dirname "$0")" >/dev/null 2>&1 ; pwd -P )"
pushd ${SCRIPTPATH} >/dev/null

helm  upgrade --install loki-stack -f values.loki-stack.kub36.yaml loki-stack/ \
    -n loki-stack --create-namespace

popd >/dev/null
echo Successfully.
