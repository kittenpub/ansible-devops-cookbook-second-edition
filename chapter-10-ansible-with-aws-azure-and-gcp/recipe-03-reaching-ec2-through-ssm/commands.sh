ansible-inventory -i inventories/cloud --host "<instance-id>"

ansible-playbook -i inventories/cloud playbooks/ssm_check.yml
