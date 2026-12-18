ansible-playbook -i inventories/production playbooks/configure_app.yml \
  --limit canary -e app_log_level=verbose

ansible-doc -t role -r roles gitforgits_app
