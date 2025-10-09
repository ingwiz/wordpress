### About this folder

All the personal information that you don't want to store in git is stored here, for example,

- tokens
- passwords
- etc

Only .sample files will be stored in a git repository. For more information, see the file `.gitignore`

### Important! Different environments

Use name of the deployment environment as prefix for secret, for example: `prod.mariadb-credentials.env` or `dev.wordpress-db-credentials.env`
