### Infrastructure setup

Read `./internal/README.md`

### Deploy Application

Use web interface of your Gitlab, or run `./wp/install-wordpress.sh`

### CI/CD Variables

CI/CD Variables set up by Infrastructure admin for each CI/CD environment

- `APP_DB_SECRET` (var) - name of a secret with Wordpress DB auth information
- `APP_NS` (var) - namespace for Wordpress APP
- `APP_SA` (var) - service account for the helm chart
- `KUBECONFIG` (File) - Kubernetes configuration file for application deployment
