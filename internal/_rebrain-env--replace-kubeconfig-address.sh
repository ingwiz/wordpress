#!/bin/bash

set -uxeo pipefail

print_usage() {
    cat<<EOF
Replacing the Kubernetes API server address with an external one ...
Usage: $0 <KUBE_CONFIG_FILE> <NEW_ADDRESS>
    <KUBE_CONFIG_FILE> - explicitly specify kubernetes config file
    <NEW_ADDRESS>      - Address must be https://NEW_ADDRESS:PORT
Don't forget to export KUBECONFIG with the config file, ~/.kube/config by default
Now KUBECONFIG=${KUBECONFIG-}
EOF
}

if [ ${#@} -lt 2 ]; then
    print_usage
    exit 1
fi

if [ ! -f "$1" ]; then
    echo Error: can not find config file $1
    print_usage
    exit 1
fi

if [ "$(curl --max-time 3 --silent -k $2 | jq -r '.kind')" != "Status" ]; then
    echo Error: bad cluster address $2
    print_usage
    exit 1
fi

export KUBECONFIG="$1"

SCRIPTPATH="$( cd -- "$(dirname "$0")" >/dev/null 2>&1 ; pwd -P )"

# get current cluster config
CLUSTER_NAME=$(kubectl config view --minify=true \
    -o jsonpath='{.clusters[0].name}')
# 
KUBE_SERVER=$(kubectl config view --minify=true \
    -o jsonpath='{.clusters[0].cluster.server}')
# CA
CA_DATA=$(kubectl config view --minify=true --raw \
    -o jsonpath='{.clusters[0].cluster.certificate-authority-data}' \
    | base64 -d)

# Quotes are very important here: "$CA_DATA"
#    --kubeconfig $APP_SA_KUBE_CONF \
kubectl config set-cluster $CLUSTER_NAME \
    --server="$2" \
    --embed-certs --certificate-authority=<(echo "$CA_DATA")

echo Please check new config:
kubectl config view --minify=true

echo Successful.
