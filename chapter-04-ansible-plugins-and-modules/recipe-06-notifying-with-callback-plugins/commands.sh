ansible-playbook -i inventories/production playbooks/show_release.yml

export GITFORGITS_WEBHOOK_URL=https://hooks.slack.com/services/T00000000/B00000000/XXXXXXXXXXXXXXXXXXXXXXXX
ansible-playbook -i inventories/production playbooks/show_release.yml
ansible-playbook -i inventories/production playbooks/migrate.yml \
  -e "change_freeze_start=$(date +%F) change_freeze_end=$(date +%F)"
