ansible-playbook -i inventories/production playbooks/check_db_access.yml

ansible-playbook -i inventories/production playbooks/check_db_access.yml \
  -e '{"db_password": 20261110}'
