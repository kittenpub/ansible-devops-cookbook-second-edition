ansible-playbook -i inventories/production playbooks/migrate.yml \
  -e "change_freeze_start=$(date +%F) change_freeze_end=$(date +%F)"
