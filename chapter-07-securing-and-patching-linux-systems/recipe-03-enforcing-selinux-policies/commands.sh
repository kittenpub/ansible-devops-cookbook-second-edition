ansible-playbook -i inventories/production playbooks/selinux.yml --limit canary

ausearch -m AVC -ts recent
