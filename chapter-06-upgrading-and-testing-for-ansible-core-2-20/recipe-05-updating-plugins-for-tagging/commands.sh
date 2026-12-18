cd ~/gitforgits-platform
ansible-galaxy collection build
cd ~/gitforgits
ansible-galaxy collection publish --server gitforgits_hub \
  ../gitforgits-platform/gitforgits-platform-1.0.1.tar.gz
ansible-galaxy collection install -r collections/requirements.yml

ansible-playbook -i inventories/production playbooks/migrate.yml \
  -e "change_freeze_start=$(date +%F)"
