curl -s https://hub.gitforgits.com/keys/gitforgits-hub.asc | \
  gpg --no-default-keyring --keyring ~/.ansible/gitforgits-hub.kbx --import

find collections -name __pycache__ -prune -exec rm -r {} +
ansible-galaxy collection verify gitforgits.platform

ansible-sign project gpg-sign .
ansible-sign project gpg-verify .
