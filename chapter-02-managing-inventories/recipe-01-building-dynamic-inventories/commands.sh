pipx inject ansible-core boto3==1.42.59 botocore==1.42.59

rm inventories/production/hosts.yml

ansible-inventory -i inventories/production --graph
