ansible-playbook playbooks/helm_cert_manager.yml

helm show values jetstack/cert-manager --version v1.19.4 | grep -E "^crds:|^replicaCount"
