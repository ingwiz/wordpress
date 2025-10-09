#!/bin/bash

set -uxeo pipefail

echo === Make App token and kubeconfig for deployment helm chart...

SCRIPTPATH="$( cd -- "$(dirname "$0")" >/dev/null 2>&1 ; pwd -P )"

pushd ${SCRIPTPATH} >/dev/null
. ../includes-bash
echo CD Environment: $CD_ENVIRONMENT

# get current cluster config
CLUSTER_NAME=$($KUBECTL config view --minify=true \
    -o jsonpath='{.clusters[0].name}')
# 
KUBE_SERVER=$($KUBECTL config view --minify=true \
    -o jsonpath='{.clusters[0].cluster.server}')
# CA
CA_DATA=$($KUBECTL config view --minify=true --raw \
    -o jsonpath='{.clusters[0].cluster.certificate-authority-data}' \
    | base64 -d)

# create token
# !! the actual duration of the issued token might be shorter, or could even be longer !!
# https://kubernetes.io/docs/tasks/configure-pod-container/configure-service-account/#manually-create-an-api-token-for-a-serviceaccount
TOKEN=$($KUBECTL -n $APP_NS create token ${APP_SA} --duration=$TOKEN_DURATION)
# clear old kubeconfig
rm -f $APP_SA_KUBE_CONF

# make new kubeconfig
# APP_KUBE_CONTEXT defined in ../infra.env
# APP_KUBE_CONTEXT=${APP_SA}@${CLUSTER_NAME}
#
$KUBECTL config set-credentials $APP_SA \
    --kubeconfig $APP_SA_KUBE_CONF \
    --token=$TOKEN \
    --user $APP_SA \
    || true

# Quotes are very important here: "$CA_DATA"
# We set explicit value for --insecure-skip-tls-verify
$KUBECTL --insecure-skip-tls-verify=false config set-cluster $CLUSTER_NAME \
    --kubeconfig $APP_SA_KUBE_CONF \
    --server="$KUBE_SERVER" \
    --embed-certs --certificate-authority=<(echo "$CA_DATA")

$KUBECTL config set-context $APP_KUBE_CONTEXT \
    --kubeconfig $APP_SA_KUBE_CONF \
    --cluster $CLUSTER_NAME \
    --user=$APP_SA \
    || true

# setup default context
$KUBECTL config use $APP_KUBE_CONTEXT --kubeconfig $APP_SA_KUBE_CONF

# crypt kubeconfig if you need
# AGE_PUBKEY=$(age-keygen -y $APP_AGE_KEY)
# sops --age $AGE_PUBKEY encrypt $APP_SA_KUBE_CONF > $APP_SA_KUBE_CONF_ENC

popd >/dev/null

echo Successful.
