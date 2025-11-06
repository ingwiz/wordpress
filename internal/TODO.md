1. Setup Alertmanager -> Telegram
2. Setup Alerts for Logs "Access denied" for MariaDB, nginx with auth, Grafana
3. Setup Alerts for some metrics (which?)
4. prometheus-kube-prometheus-stack-prometheus-0: replicas 2->1
5. kube-prometheus-stack-grafana-fc5c75f48-7njm6: replicas 3->1
6. loki-0: replicas 2 - can we reduce to 1 ?
7. Maybe NFS pvc should be created at the infrastructure creation stage?
8. MariaDB helm chart -> MySQL Kubernetes operator
9. Database backup
10. Terraform for Yandex Managed Service for Kubernetes
11. Set a preset password for wordpress user
12. Fix API_EXT_IP in gitlab playbook