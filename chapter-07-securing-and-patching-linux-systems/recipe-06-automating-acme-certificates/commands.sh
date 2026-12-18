ansible-playbook -i inventories/production playbooks/acme_certs.yml \
  -e acme_directory=https://acme-staging-v02.api.letsencrypt.org/directory

ansible-playbook -i inventories/production playbooks/acme_certs.yml
