#!/bin/bash

set -uxeo pipefail

echo === Setting up fluent-bit...

SCRIPTPATH="$( cd -- "$(dirname "$0")" >/dev/null 2>&1 ; pwd -P )"
pushd ${SCRIPTPATH} >/dev/null
. ../includes-bash

$HELM upgrade --install fluent-bit -f values.fluent-bit.kub36.yaml ./fluent-bit/ \
    -n fluent-bit --create-namespace

popd >/dev/null
echo Successfully.
