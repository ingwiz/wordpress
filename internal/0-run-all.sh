#!/bin/bash

set -uxeo pipefail

echo === Setting up Infrastructure...

SCRIPTPATH="$( cd -- "$(dirname "$0")" >/dev/null 2>&1 ; pwd -P )"

pushd ${SCRIPTPATH} >/dev/null
. ./setup_infra.env
popd >/dev/null

# check if $KUBECTL works
$KUBECTL get ns > /dev/null