ansible-playbook playbooks/docker_web.yml

docker ps --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"
