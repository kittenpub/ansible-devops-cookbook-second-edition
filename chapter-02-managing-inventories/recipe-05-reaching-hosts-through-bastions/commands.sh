ansible web1.gitforgits.com -i inventories/production -m ansible.builtin.ping

ssh -o StrictHostKeyChecking=accept-new ansible@bastion.gitforgits.com true

rm -rf ~/.ansible/cp

ansible webservers -i inventories/production -m ansible.builtin.ping
