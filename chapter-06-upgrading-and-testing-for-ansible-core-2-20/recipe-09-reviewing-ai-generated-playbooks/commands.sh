ansible-lint playbooks/db_backup.yml

ansible-playbook -i inventories/production playbooks/db_backup.yml --check
