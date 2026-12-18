ansible-playbook -i inventories/production playbooks/show_release.yml

ansible-playbook -i inventories/production playbooks/show_release.yml \
  -e release_channel=stabel
