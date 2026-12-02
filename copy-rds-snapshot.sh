#!/bin/bash
set -euo pipefail

SOURCE_REGION="ap-southeast-2"
DEST_REGION="ap-south-2"
DB_INSTANCE="database-1"

# Find latest automated snapshot
SNAPSHOT_ARN=$(aws rds describe-db-snapshots \
  --region "$SOURCE_REGION" \
  --db-instance-identifier "$DB_INSTANCE" \
  --snapshot-type automated \
  --query 'sort_by(DBSnapshots,&SnapshotCreateTime)[-1].DBSnapshotArn' \
  --output text)

if [[ -z "$SNAPSHOT_ARN" || "$SNAPSHOT_ARN" == "None" ]]; then
  echo "No automated snapshot found."
  exit 1
fi

# Copy snapshot to DR region
aws rds copy-db-snapshot \
  --region "$DEST_REGION" \
  --source-db-snapshot-identifier "$SNAPSHOT_ARN" \
  --target-db-snapshot-identifier "icloudems-dr-$(date +%Y%m%d%H%M%S)"

echo "Snapshot copy initiated successfully."