ansible-inventory -i inventories/production --graph

ls ~/.cache/gitforgits/inventory

AWS_ENDPOINT_URL=http://127.0.0.1:9 \
  ansible-inventory -i inventories/production --graph webservers
