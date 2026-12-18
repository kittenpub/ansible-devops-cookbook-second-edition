ansible-playbook -i inventories/production playbooks/render_config.yml \
  --limit web1.gitforgits.com

ANSIBLE_ENABLE_TASK_DEBUGGER=True ansible-playbook -i inventories/production \
  playbooks/render_config.yml --limit web1.gitforgits.com

sed -i 's/app_prot/app_port/' playbooks/templates/gitforgits.env.j2
