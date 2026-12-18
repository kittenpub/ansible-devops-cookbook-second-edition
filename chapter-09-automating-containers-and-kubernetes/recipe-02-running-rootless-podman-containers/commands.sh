ansible-playbook playbooks/podman_worker.yml

podman top gitforgits-worker huser user
systemctl --user daemon-reload
systemctl --user start gitforgits-worker
loginctl enable-linger ansible
