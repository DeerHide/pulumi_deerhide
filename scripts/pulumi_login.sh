#!/usr/bin/env bash

# Source .env file
if [ -f .env ]; then
    set -a
    source .env
    set +a
else
    echo "Warning: .env file not found"
fi

if [ -z "$AWS_ACCESS_KEY" ] || [ -z "$AWS_SECRET_KEY" ]; then
    echo "AWS_ACCESS_KEY and AWS_SECRET_KEY must be set"
    exit 1
fi

# Set AWS environment variables for Pulumi
export AWS_ACCESS_KEY_ID="$AWS_ACCESS_KEY"
export AWS_SECRET_ACCESS_KEY="$AWS_SECRET_KEY"
export AWS_DEFAULT_REGION="us-east-1"

pulumi login "s3://pulumi-backend-clb-deerhide-run?endpoint=minio.bunryl.deerhide.run&region=us-east-1&s3ForcePathStyle=true"
