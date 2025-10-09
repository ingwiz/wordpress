#!/bin/bash

set -uxeo pipefail

echo === Setting up Gitlab Variables...

SCRIPTPATH="$( cd -- "$(dirname "$0")" >/dev/null 2>&1 ; pwd -P )"
pushd ${SCRIPTPATH} 

. setup_infra.vars
sops encrypt $GITLAB_API_YAML > gitlab/files/secrets-gitlab.enc.yaml

export SA_KUBE_CONF APP_AGE_KEY

pushd gitlab >/dev/null
python -m venv .venv || true
. .venv/bin/activate
pip3 install -r requirements.txt

ansible-playbook gitlab-set-project-vars.yaml -vv

deactivate
popd >/dev/null
echo Successful.
