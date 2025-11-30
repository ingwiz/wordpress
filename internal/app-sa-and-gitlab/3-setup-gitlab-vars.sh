#!/bin/bash

set -uxeo pipefail

echo === Setting up Gitlab Variables...

SCRIPTPATH="$( cd -- "$(dirname "$0")" >/dev/null 2>&1 ; pwd -P )"
pushd ${SCRIPTPATH} 
. ../includes-bash

. <(sops decrypt ../secrets.enc/gitlab-project-api-token.sops.env)
. <(sops decrypt ../secrets.enc/${CD_ENVIRONMENT}.wordpress-db-credentials.sops.env)

# rm -rf .venv/
python -m venv .venv || true
. .venv/bin/activate
pip3 install -r requirements.txt

#WORDPRESS_ADMIN_USER=admin
WORDPRESS_ADMIN_PASSWORD=$(dd if=/dev/urandom count=1 bs=8 2>/dev/null | base64)
#WORDPRESS_ADMIN_EMAIL=specify@your.mail.org

ansible-playbook gitlab-set-project-vars.yaml -vv --extra-vars "
    kubeconfig=$APP_SA_KUBE_CONF
    gitlab_project_api_token=$GITLAB_PROJECT_API_TOKEN
    cd_environment=$CD_ENVIRONMENT
    app_ns=$APP_NS
    app_sa=$APP_SA
    app_db_secret=$APP_DB_SECRET
    api_host=${API_HOST:-}
    api_ext_ip=${API_EXT_IP:-}
    wordpress_admin_user=$WORDPRESS_ADMIN_USER
    wordpress_admin_password=$WORDPRESS_ADMIN_PASSWORD
    wordpress_admin_email=$WORDPRESS_ADMIN_EMAIL
"

deactivate
popd >/dev/null
echo Successful.
