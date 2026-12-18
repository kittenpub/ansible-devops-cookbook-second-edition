ansible-playbook -i inventories/production playbooks/rolling_deploy.yml

ansible-playbook -i inventories/production playbooks/rolling_deploy.yml --skip-tags restart
