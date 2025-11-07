#!/usr/bin/env bash
set -euo pipefail
PROJECT_ID=${PROJECT_ID:-your-gcp-project-dev}
echo '{"order_id":"demo-1","created_at":"2025-01-01T00:00:00Z"}' |   gsutil cp - "gs://$PROJECT_ID-dev-ecom-raw/dt=2025-01-01/demo.json"
echo "Uploaded demo object."
