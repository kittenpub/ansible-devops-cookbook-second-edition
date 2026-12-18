ansible webservers -i inventories/production \
  -m ansible.builtin.debug -a var=app_log_level

ansible webservers -i inventories/production \
  -m ansible.builtin.debug -a var=app_log_level
