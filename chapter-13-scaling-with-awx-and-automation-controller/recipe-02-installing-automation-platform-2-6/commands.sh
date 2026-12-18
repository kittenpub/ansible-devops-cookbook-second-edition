ansible-playbook -i inventory ansible.containerized_installer.install \
  -e @secrets.yml --vault-id prod@~/.vault/gitforgits-prod
