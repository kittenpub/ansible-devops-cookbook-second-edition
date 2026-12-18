cd decision-environment
ansible-builder build --container-runtime docker
cd ..

ansible-playbook playbooks/eda_controller.yml
