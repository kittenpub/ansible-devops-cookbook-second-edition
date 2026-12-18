ansible-creator init collection gitforgits.platform ~/gitforgits-platform

cd ~/gitforgits-platform
rm plugins/*/sample_*.py
rm -r roles/run
cp -r ~/gitforgits/plugins/. plugins/
sed -i '/module_name="gitforgits_migrate",/d' \
  plugins/action/gitforgits_migrate.py
sed -i 's/\[gitforgits_cmdb\]/[gitforgits.platform.gitforgits_cmdb]/' \
  plugins/inventory/gitforgits_cmdb.py
sed -i 's/>=2.15.0/>=2.19.0/' meta/runtime.yml

ansible-galaxy collection build
cd ~/gitforgits
export ANSIBLE_GALAXY_SERVER_GITFORGITS_HUB_TOKEN=<hub-api-token>
ansible-galaxy collection publish --server gitforgits_hub \
  ../gitforgits-platform/gitforgits-platform-1.0.0.tar.gz

ansible-galaxy collection install -r collections/requirements.yml

rm -r plugins
sed -i -e '/= plugins\//d' \
  -e 's/= gitforgits_notify/= gitforgits.platform.gitforgits_notify/' \
  -e 's/, gitforgits_cmdb/, gitforgits.platform.gitforgits_cmdb/' ansible.cfg
sed -i 's/ gitforgits_migrate:/ gitforgits.platform.gitforgits_migrate:/' \
  playbooks/migrate.yml
sed -i "s/'gitforgits_release'/'gitforgits.platform.gitforgits_release'/" \
  playbooks/show_release.yml
sed -i 's/| mask_secret/| gitforgits.platform.mask_secret/' \
  playbooks/check_db_access.yml
sed -i 's/: gitforgits_cmdb/: gitforgits.platform.gitforgits_cmdb/' \
  inventories/cmdb/gitforgits.cmdb.yml
