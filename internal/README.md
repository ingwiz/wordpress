### Setup infrastructure for our application

1. Make environment file (prod.env or dev.env) and make a soft-link to it with name infra.env (`infra.env -> ENV-FILE`)
2. Specify secrets for the environment in the `secrets/` forder. See `secrets/.sample` files for examples.
3. Encrypt secrets: `./encrypt-secrets.sh`. Look in the file for the secrets list.
4. Specify hosts for monitoring ingresses in the `./monitoring/(prod|env).values.*.yaml` files.
5. Install ingress-nginx and certmgr operators: `./setup-ingress-nginx-and-certmgr.sh`
6. Install Loki: `./logs/install-loki.sh`
7. Install Fluent-bit: `./logs/install-fluent-bit.sh`
8. Install Monitoring: `./monitoring/install-kube-prometheus-stack.sh`
9. Install Database: `./db/install-mariadb.sh`
10. Install NFS Provisioner: `./nfs-provisioner/install-nfs-provisioner.sh`.
11. Prepare Gitlab environment:
- Creating sa and DB secret for App: `./app-sa-and-gitlab/1-ns-sa-and-secret.sh`
- Createing KUBECONFIG for Deploy App: `./app-sa-and-gitlab/2-make-kubeconfig-with-sa-token.sh`
- Check the `gitlab_project` and `gitlab_api_url` variables in the `./app-sa-and-gitlab/vars/gitlab_vars.yaml` file
- and run `./app-sa-and-gitlab/3-setup-gitlab-vars.sh` to configure Gitlab Environment for App.


Now the infrastructure is ready for the deployment of our Application