#!/usr/bin/env bash
set -euo pipefail
BUCKET="tfstate-root-yourorg"
REGION="US"
gsutil mb -l "$REGION" "gs://$BUCKET" || true
gsutil versioning set on "gs://$BUCKET"
echo "Created/verified bucket: $BUCKET"
