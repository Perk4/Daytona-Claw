#!/bin/bash
# Daytona + OpenClaw Setup Script

set -e

# Load environment variables
if [ -f .env ]; then
    export $(grep -v '^#' .env | xargs)
fi

echo "=== Daytona + OpenClaw Setup ==="
echo

# Check for Daytona CLI
if ! command -v daytona &> /dev/null; then
    echo "Installing Daytona CLI..."
    mkdir -p ~/bin
    curl -Lo ~/bin/daytona "https://download.daytona.io/cli/latest/daytona-linux-amd64"
    chmod +x ~/bin/daytona
    export PATH="$HOME/bin:$PATH"
fi

echo "Daytona CLI version: $(daytona --version)"

# Check for API key
if [ -z "$DAYTONA_API_KEY" ]; then
    echo "Error: DAYTONA_API_KEY not set in .env file"
    echo "Get your API key from: https://app.daytona.io/dashboard/keys"
    exit 1
fi

# Login to Daytona
echo "Logging in to Daytona..."
daytona login --api-key="$DAYTONA_API_KEY"

# Create sandbox
echo "Creating OpenClaw sandbox..."
daytona sandbox create --name openclaw --snapshot daytona-medium --auto-stop 0

echo
echo "=== Setup Complete ==="
echo
echo "Next steps:"
echo "1. SSH into sandbox:  daytona ssh openclaw"
echo "2. Run onboarding:    openclaw onboard"
echo "3. Start gateway:     nohup openclaw gateway run > /tmp/gateway.log 2>&1 &"
echo "4. Get dashboard URL: daytona preview-url openclaw --port 18789"
