#!/bin/bash

# Load configuration from the separate, untracked config file
source ./deploy_config.sh

echo "🚀 Deploying website to AWS using scp..."

scp -i $KEY_FILE -r * ubuntu@$SERVER_IP:/var/www/html/

echo "✅ Deployment complete!"
