tail -n +1 inventories/production/group_vars/*.yml \
  inventories/production/host_vars/*.yml

ansible-inventory -i inventories/production --graph --vars webservers

ansible webservers -i inventories/production \
  -m ansible.builtin.debug -a var=app_log_level -e app_log_level=error

rm inventories/production/host_vars/web3.gitforgits.com.yml
ansible web3.gitforgits.com -i inventories/production \
  -m ansible.builtin.debug -a var=app_log_level
