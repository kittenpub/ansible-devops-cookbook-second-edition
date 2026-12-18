cd execution-environment
ansible-builder build --container-runtime docker \
  --galaxy-keyring ~/.ansible/gitforgits-hub.kbx
cd ..
