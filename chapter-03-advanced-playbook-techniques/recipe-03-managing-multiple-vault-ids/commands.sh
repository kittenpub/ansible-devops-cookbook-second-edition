install -d -m 700 ~/.vault
openssl rand -base64 32 > ~/.vault/gitforgits-prod
openssl rand -base64 32 > ~/.vault/gitforgits-staging
chmod 600 ~/.vault/gitforgits-*

ansible-vault encrypt_string --encrypt-vault-id prod --stdin-name db_password

ANSIBLE_VAULT_IDENTITY_LIST=staging@~/.vault/gitforgits-staging \
  ansible web2.gitforgits.com -i inventories/production \
  -m ansible.builtin.debug -a var=db_password
