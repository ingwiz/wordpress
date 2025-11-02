#!/bin/sh

if [ "$1" != "--i-am-sure" ]; then
    echo Please confirm your understanding of your action.
    exit 1
fi

set -x

helm -n wordpress delete wordpress
kubectl delete ns wordpress

helm -n mariadb delete mariadb
kubectl delete ns mariadb

helm -n nfs-provisioner delete nfs-provisioner
kubectl delete ns nfs-provisioner

helm -n monitoring delete kube-prometheus-stack
kubectl delete ns monitoring

helm -n loki delete loki
kubectl delete ns loki

helm -n fluent-bit delete fluent-bit
kubectl delete ns fluent-bit

helm -n cert-manager delete cert-manager
kubectl delete crd   issuers.cert-manager.io   clusterissuers.cert-manager.io   certificates.cert-manager.io   certificaterequests.cert-manager.io   orders.acme.cert-manager.io   challenges.acme.cert-manager.io
kubectl delete ns cert-manager

helm -n ingress-nginx delete ingress-nginx
kubectl delete ns ingress-nginx

kubectl get ns