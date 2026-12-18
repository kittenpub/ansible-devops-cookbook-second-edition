pip install ansible-rulebook==1.2.1 pyparsing==3.2.5
ansible-galaxy collection install -r collections/requirements.yml

export GITHUB_WEBHOOK_SECRET="<shared-webhook-secret>"

export ANSIBLE_CONFIG=$PWD/ansible.cfg
ansible-rulebook -r rulebooks/release_webhook.yml -i inventories/production \
  --env-vars GITHUB_WEBHOOK_SECRET
