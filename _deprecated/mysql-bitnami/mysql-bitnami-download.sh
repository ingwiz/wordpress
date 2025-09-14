#!/bin/bash

set -uxeo pipefail

# echo === Pulling Mysql Helm Chart
echo Important note.
echo Beginning August 28th, 2025, Bitnami will evolve its public catalog to offer a curated set of hardened, security-focused images under the new Bitnami Secure Images initiative.
echo https://news.broadcom.com/app-dev/broadcom-introduces-bitnami-secure-images-for-production-ready-containerized-applications

SCRIPTPATH="$( cd -- "$(dirname "$0")" >/dev/null 2>&1 ; pwd -P )"
pushd ${SCRIPTPATH}/../.charts >/dev/null

helm pull  oci://registry-1.docker.io/bitnamicharts/mysql \
    --untar --untardir ../.charts/

popd >/dev/null
echo Successful.