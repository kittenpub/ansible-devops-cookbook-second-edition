curl -s -X POST \
  -H "Authorization: Bearer $AAP_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"extra_vars": {"target_version": "2.4.1", "change_ticket": "CHG-48213"}}' \
  https://aap.gitforgits.com/api/controller/v2/job_templates/42/launch/

curl -s -H "Authorization: Bearer $AAP_TOKEN" \
  https://aap.gitforgits.com/api/controller/v2/jobs/<job-id>/
