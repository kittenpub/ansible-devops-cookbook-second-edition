ansible-playbook -i inventories/production playbooks/patch_fleet.yml --check

ansible-playbook -i inventories/production playbooks/patch_fleet.yml --limit canary

ansible-playbook -i inventories/production playbooks/patch_fleet.yml
