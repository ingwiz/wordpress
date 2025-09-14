### About this folder

All the personal information that you don't want to store in git is stored here, for example,

- tokens
- passwords
- etc

For more information, see the file `.gitignore`

##### Encrypting only parts of a file: https://getsops.io/docs/#encrypting-only-parts-of-a-file

- mysql-cfg.yaml:
```
sops encrypt --encrypted-suffix 'password' mysql-cfg.yaml > ../secrets.enc/mysql-cfg.enc.yaml
```

#### Decrypt

```
export SOPS_AGE_KEY_FILE=$INFRA_AGE_KEY
sops decrypt ./manifests.mysql/mysql-root-password-secret.enc.yaml \
    | $KUBECTL apply -f -
unset SOPS_AGE_KEY_FILE
```

// ##### regitsry-auth.env file

// Copy `regitsry-auth.env.sample` file and use as template.


#### old mysql chart, but with metrics
https://github.com/helm/charts/blob/master/stable/mysql/README.md