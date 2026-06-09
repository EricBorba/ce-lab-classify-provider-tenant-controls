#!/bin/bash
# check-s3-encryption.sh
# Checks encryption status of all S3 buckets in the current AWS account

echo "Checking S3 bucket encryption status..."
echo "----------------------------------------"

aws s3api list-buckets --query 'Buckets[*].Name' --output text | tr '\t' '\n' | \
while read bucket; do
  encryption=$(aws s3api get-bucket-encryption --bucket "$bucket" 2>&1)

  if echo "$encryption" | grep -q "ServerSideEncryptionConfigurationNotFoundError"; then
    echo "❌ $bucket - NOT ENCRYPTED"
  else
    algorithm=$(echo "$encryption" | python3 -c "import sys,json; rules=json.load(sys.stdin)['ServerSideEncryptionConfiguration']['Rules']; print(rules[0]['ApplyServerSideEncryptionByDefault']['SSEAlgorithm'])" 2>/dev/null || echo "ENCRYPTED")
    echo "✅ $bucket - ENCRYPTED ($algorithm)"
  fi
done

echo "----------------------------------------"
echo "Done."
