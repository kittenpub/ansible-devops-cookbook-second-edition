ansible-galaxy collection install -r collections/requirements.yml
pip install docker==7.1.0

cd roles/gitforgits_app
molecule create
docker ps
