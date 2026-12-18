ansible-galaxy role install -r roles/requirements.yml

ANSIBLE_INJECT_FACT_VARS=true ansible-playbook -i inventories/production \
  playbooks/cis_baseline.yml --limit canary --check
