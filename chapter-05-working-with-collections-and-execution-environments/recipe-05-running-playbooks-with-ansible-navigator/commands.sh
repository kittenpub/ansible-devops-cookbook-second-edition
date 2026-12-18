ansible-navigator run playbooks/migrate.yml -i inventories/production \
  --mode stdout

ansible-navigator exec -- ansible-galaxy collection list gitforgits.platform
