opa test policies -v

opa eval -d policies/gitforgits_jobs.rego -i policies/tests/frozen_developer.json \
  'data.gitforgits_jobs.decision' --format pretty
