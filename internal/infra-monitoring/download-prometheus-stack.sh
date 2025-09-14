#!/bin/bash

set -uxeo pipefail

echo === Setting up kube-prometheus-stack...

SCRIPTPATH="$( cd -- "$(dirname "$0")" >/dev/null 2>&1 ; pwd -P )"
pushd ${SCRIPTPATH} >/dev/null

rm -rf kube-prometheus-stack/*
helm pull oci://ghcr.io/prometheus-community/charts/kube-prometheus-stack \
  --version 77.0.2 \
  --untar

popd >/dev/null
echo Successfully.
