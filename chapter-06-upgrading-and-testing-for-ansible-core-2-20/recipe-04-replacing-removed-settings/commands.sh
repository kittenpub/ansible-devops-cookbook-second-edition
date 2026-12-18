ansible-playbook playbooks/archive_logs.yml --syntax-check

ansible-playbook -i inventories/production playbooks/archive_logs.yml --limit canary
