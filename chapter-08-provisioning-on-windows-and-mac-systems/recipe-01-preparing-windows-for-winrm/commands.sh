pip install pywinrm==0.5.0

ansible-inventory -i inventories/windows --graph

ansible windows -i inventories/windows -m ansible.windows.win_ping
