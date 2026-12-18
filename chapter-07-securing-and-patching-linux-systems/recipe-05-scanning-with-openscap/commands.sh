ansible-playbook -i inventories/production playbooks/scap_scan.yml --limit canary

oscap xccdf generate fix --fix-type ansible \
  --output remediation.yml /var/lib/gitforgits/scap-results.xml
