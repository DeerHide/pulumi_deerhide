#!/usr/bin/env bash

# Source .env file
if [ -f .env ]; then
    set -a
    source .env
    set +a
else
    echo "Warning: .env file not found"
fi

TARGET=bunryl

if [ -z "$AWS_ACCESS_KEY" ] || [ -z "$AWS_SECRET_KEY" ]; then
    echo "ACCESS_KEY and SECRET_KEY must be set"
    exit 1
fi

mc admin accesskey create \
    --access-key $AWS_ACCESS_KEY \
    --secret-key $AWS_SECRET_KEY \
    --name "PulumiAccessKey" \
    --description "Pulumi Credentials" \
    --policy policy.json \
    $TARGET

mc alias set pulumi https://minio.bunryl.deerhide.run $AWS_ACCESS_KEY $AWS_SECRET_KEY
