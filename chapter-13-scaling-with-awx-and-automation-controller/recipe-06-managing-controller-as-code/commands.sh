pip install awxkit
awx export --job_templates --workflow_job_templates > controller-export.json

ansible-playbook playbooks/controller_config.yml --check --diff

ansible-playbook playbooks/controller_config.yml
