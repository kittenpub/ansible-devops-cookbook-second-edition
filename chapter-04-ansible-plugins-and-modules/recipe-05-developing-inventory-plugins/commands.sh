sudo install -d /srv/cmdb
sudo cp cmdb/gitforgits-export.json /srv/cmdb/gitforgits-export.json

ansible-inventory -i inventories/cmdb --graph
