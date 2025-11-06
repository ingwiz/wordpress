### Setup infrastructure for our application

0. If you have not the kubeconfig file, download it to the `./secrets` and read `If the Cluster certificate issued for internal IP only` section below. Don't forget do `export KUBECONFIG=<fullpath-to-kubeconfig.file>` if the path to your kubernetes configuration file is non-default.
1. Make environment file (`prod.env` or `dev.env`) and make a soft-link to it with name infra.env (`infra.env -> ENV-FILE`)
2. Specify secrets for the environment in the `secrets/` forder. See `secrets/.sample` files for examples.
3. Encrypt secrets: `./encrypt-secrets.sh`. Look in the file for the secrets list.
4. Specify hosts for monitoring ingresses in the `./monitoring/(prod|dev).values.*.yaml` files.
5. Install nfs-common on all worker nodes
6. Install NFS Provisioner: `./nfs-provisioner/install-nfs-provisioner.sh`
- if you do not have a storageclass by default (for **dev** only: the Rebrain test stand doesn't have one), make it for NFS Provisioner (read here for details: https://kubernetes.io/docs/tasks/administer-cluster/change-default-storage-class/):
```
kubectl patch storageclass nfs-client -p '{"metadata": {"annotations":{"storageclass.kubernetes.io/is-default-class":"true"}}}'
```
7. Install ingress-nginx (if it is not already installed): `./setup-ingress-nginx.sh`
> [!NOTE]
> If your LoadBalancer hasn't static external IP, you can get LB address via `kubectl -n ingress-nginx get service ingress-nginx-controller -o yaml`.
> If you have a problem with the certificates Challenge stage, please replace `spec.externalTrafficPolicy: Local -> Cluster` in the service: `kubectl -n ingress-nginx patch service ingress-nginx-controller -p '{"spec": {"externalTrafficPolicy": "Cluster"}}'`
8. Install cert-manager: `./cert-manager/setup-certmgr.sh`
9. Install Loki: `./logs/install-loki.sh`
10. Install Fluent-bit: `./logs/install-fluent-bit.sh`
11. Install Monitoring: `./monitoring/install-kube-prometheus-stack.sh`
12. Install Database: `./db/install-mariadb.sh`
13. Prepare Gitlab environment:
  - Creating sa and DB secret for App: `./app-sa-and-gitlab/1-ns-sa-and-secret.sh`
  - Creating KUBECONFIG for Deploy App: `./app-sa-and-gitlab/2-make-kubeconfig-with-sa-token.sh`
  - Check the `gitlab_project` and `gitlab_api_url` variables in the `./app-sa-and-gitlab/vars/gitlab_vars.yaml` file
  - ... and run `./app-sa-and-gitlab/3-setup-gitlab-vars.sh` to configure Gitlab Environment for App.


Now the infrastructure is ready for the deployment of our Application

#### If the Cluster certificate issued for internal IP only

1. Use `./_rebrain-env--get-kubeserves-altnames.sh` to check the certificate CN and Alt Names
2. Use `./_rebrain-env--replace-kubeconfig-address.sh` to replace a Cluster API address for the external one. You have a choice:
  - use DNS name from certificate and add a corresponding entry to `/etc/hosts`. If you do that, you will have to transfer this entry to the APP CI. But if you don't like this option, choose the second option:
  - use `--insecure-skip-tls-verify` for the `kubectl` command (look at `./dev.env`) and `--kube-insecure-skip-tls-verify` for the `helm` in the APP CI

#### If you reinstalled cert-manager

Clean crd resources (https://artifacthub.io/packages/helm/cert-manager/cert-manager) :
```
kubectl delete crd \
  issuers.cert-manager.io \
  clusterissuers.cert-manager.io \
  certificates.cert-manager.io \
  certificaterequests.cert-manager.io \
  orders.acme.cert-manager.io \
  challenges.acme.cert-manager.io

kubectl delete ns cert-manager
```

####

About ingress option `acme.cert-manager.io/http01-edit-in-place: "true"` read here: https://cert-manager.io/v1.2-docs/faq/acme/#http01-troubleshooting