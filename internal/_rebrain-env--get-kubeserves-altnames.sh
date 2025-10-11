#!/bin/bash

set -uxeo pipefail

print_usage() {
    cat<<EOF
Getting CN and Altnames from Kubernetes server certificate...
Usage: $0 <SERVER_ADDRESS>
    <KUBE_CONFIG_FILE> - explicitly specify kubernetes config file
    <SERVER_ADDRESS>      - Address must be [https://]ADDRESS:PORT
EOF
}

if [ ${#@} -lt 1 ]; then
    print_usage
    exit 1
fi

HOST_PORT=${1#*//}

if [ "$(curl --max-time 3 --silent -k https://$HOST_PORT | jq -r '.kind')" != "Status" ]; then
    echo Error: bad cluster address $1
    print_usage
    exit 1
fi

cert=$(echo | openssl s_client -connect $HOST_PORT | openssl x509 -text -noout)

grep -F -- "Subject: CN=" <<< "$cert"
grep -A 1 -F -- "X509v3 Subject Alternative Name:" <<< "$cert"

echo Successful.
