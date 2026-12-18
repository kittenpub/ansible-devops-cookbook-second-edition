ansible-playbook -i inventories/windows playbooks/win_ssh.yml

ansible windows -i inventories/windows -m ansible.windows.win_ping
