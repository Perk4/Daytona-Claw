#!/bin/bash
# Daytona + OpenClaw Start Script

set -e

# Load environment variables
if [ -f .env ]; then
    export $(grep -v '^#' .env | xargs)
fi

echo "=== Daytona + OpenClaw Startup ==="
echo

# Check for Daytona CLI
if ! command -v daytona &> /dev/null; then
    echo "Error: Daytona CLI not found. Run setup.sh first."
    exit 1
fi

# Check for API key
if [ -z "$DAYTONA_API_KEY" ]; then
    echo "Error: DAYTONA_API_KEY not set in .env file"
    exit 1
fi

# Ensure logged in
echo "Checking Daytona authentication..."
daytona login --api-key="$DAYTONA_API_KEY" 2>/dev/null || true

# Check if sandbox exists and get its state
echo "Checking sandbox status..."
SANDBOX_STATE=$(daytona sandbox info openclaw 2>/dev/null | grep "State" | awk '{print $2}')

if [ -z "$SANDBOX_STATE" ]; then
    echo "Error: Sandbox 'openclaw' not found. Run setup.sh first to create it."
    exit 1
fi

if [ "$SANDBOX_STATE" != "STARTED" ]; then
    echo "Sandbox is $SANDBOX_STATE. Starting it..."
    daytona sandbox start openclaw
    sleep 3
fi

echo "Sandbox 'openclaw' is running."

# Check if gateway is running
echo "Checking OpenClaw gateway status..."
if daytona exec openclaw -- pgrep -x openclaw >/dev/null 2>&1; then
    echo "Gateway is running."
else
    echo
    echo "Gateway is NOT running. Start it manually:"
    echo "  1. SSH in:  daytona ssh openclaw"
    echo "  2. Run:     nohup openclaw gateway run > /tmp/gateway.log 2>&1 &"
    echo "  3. Exit SSH and run this script again"
    echo
    exit 0
fi

# Get the dashboard URL
echo
echo "Getting dashboard URL..."
DASHBOARD_URL=$(daytona preview-url openclaw --port 18789 2>/dev/null)

echo
echo "=== OpenClaw is Running ==="
echo
echo "Dashboard URL: $DASHBOARD_URL"
echo
echo "If this is your first time, you'll need to:"
echo "  1. Open the dashboard URL above"
echo "  2. Enter your gateway token (from onboarding)"
echo "  3. Pair your browser when prompted"
echo
echo "Useful commands:"
echo "  SSH into sandbox:     daytona ssh openclaw"
echo "  List pending devices: daytona exec openclaw -- openclaw devices list"
echo "  Approve a device:     daytona exec openclaw -- openclaw devices approve REQUEST_ID"
echo "  View gateway logs:    daytona exec openclaw -- tail /tmp/gateway.log"
echo "  Stop gateway:         daytona exec openclaw -- openclaw gateway stop"
echo
