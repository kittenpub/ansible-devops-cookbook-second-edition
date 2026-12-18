ansible-rulebook -r rulebooks/alert_remediation.yml -i inventories/production

curl -s -X POST http://localhost:5002/ -H 'Content-Type: application/json' -d '{
  "alerts": [{"status": "firing",
              "labels": {"alertname": "GitforGitsDiskFilling", "instance": "web2.gitforgits.com:9100"}}]
}'
