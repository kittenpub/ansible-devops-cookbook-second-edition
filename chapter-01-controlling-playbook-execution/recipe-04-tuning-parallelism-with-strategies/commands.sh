ANSIBLE_CALLBACKS_ENABLED=ansible.posix.timer \
  ansible-playbook -i inventories/production playbooks/warm_caches.yml

ANSIBLE_STRATEGY=free ANSIBLE_CALLBACKS_ENABLED=ansible.posix.timer \
  ansible-playbook -i inventories/production playbooks/warm_caches.yml

ANSIBLE_CALLBACKS_ENABLED=ansible.posix.timer \
  ansible-playbook -i inventories/production playbooks/warm_caches.yml
