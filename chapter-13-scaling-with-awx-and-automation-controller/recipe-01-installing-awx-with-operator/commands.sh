ansible-playbook playbooks/awx_install.yml

kubectl -n awx get secret awx-gitforgits-admin-password -o jsonpath="{.data.password}" | base64 -d
