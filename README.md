### Infrastructure setup

Read `./internal/README.md`

### Deploy Application

Use web interface of your Gitlab, or run `./wp/install-wordpress.sh`

### CI/CD Variables

You will need to set the following variables yourself:

- `WORDPRESS_ADMIN_USER`
- `WORDPRESS_ADMIN_PASSWORD`
- `WORDPRESS_ADMIN_EMAIL`

CI/CD Variables set up by Infrastructure admin for each CI/CD environment

- `APP_DB_SECRET` (var) - name of a secret with Wordpress DB auth information
- `APP_NS` (var) - namespace for Wordpress APP
- `APP_SA` (var) - service account for the helm chart
- `KUBECONFIG` (File) - Kubernetes configuration file for application deployment


#### If you want to reset all Wordpress data

1. Run `kubectl run -it --rm --image wordpress:cli-2.12 wordpress-cli -- bash`
2. Export the next variables:
```
export WORDPRESS_DB_HOST=mariadb.mariadb.svc.cluster.local (If only it hadn't been changed!)
export WORDPRESS_DB_PASSWORD=<password>
export WORDPRESS_DB_USER=<db_user>
export WORDPRESS_DB_NAME=<database>
```
You can see them in the secret `APP_DB_SECRET` (`wp-db-secret`, by default):
`kubectl -n wordpress get secret <secret_name> -o yaml`