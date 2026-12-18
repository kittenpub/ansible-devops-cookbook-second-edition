aws iam create-open-id-connect-provider \
  --url https://token.actions.githubusercontent.com \
  --client-id-list sts.amazonaws.com

ansible-playbook playbooks/ci_oidc_role.yml
