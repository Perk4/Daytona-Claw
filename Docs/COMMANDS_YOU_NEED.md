Excellent! Setup complete. Here's a summary:

  Daytona + OpenClaw Setup Complete

  Sandbox Status:
  - Name: openclaw
  - Status: Running
  - OpenClaw Version: 2026.2.1
  - Model: anthropic/claude-opus-4-5

  Dashboard URL:
  https://18789-qeim0tlnmbgydpjs.proxy.daytona.works

  (This URL expires after 1 hour by default)

  Files Created:
  - .env - Your API keys (gitignored)
  - .env.example - Template for others
  - .gitignore - Protects secrets
  - setup.sh - Automated setup script

  Useful Commands

  # SSH into sandbox
  daytona ssh openclaw

  # Check gateway logs
  daytona sandbox exec openclaw "cat /tmp/gateway.log"

 # Select gateway from options
    openclaw config set gateway.bind loopback
  # Full Manual 
    openclaw config --section gateway

  # Get a new preview URL (when expired)
  daytona preview-url openclaw --port 18789

  # List/approve devices
  daytona sandbox exec openclaw "openclaw devices list"
  daytona sandbox exec openclaw "openclaw devices approve
  REQUEST_ID"

  # Stop sandbox
  daytona sandbox stop openclaw

  # Restart gateway
  daytona sandbox exec openclaw "bash -c 'nohup openclaw gateway
  run > /tmp/gateway.log 2>&1 &'"

  Sources:
  - https://learn.arm.com/learning-paths/cross-platform/daytona/i
  nstall/
  - https://download.daytona.io/


    - daytona archive - Archive a sandbox
  - daytona autocomplete - Adds a completion script for your shell environment
  - daytona create - Create a new sandbox
  - daytona delete - Delete a sandbox
  - daytona docs - Opens the Daytona documentation in your default browser.
  - daytona exec - Execute a command in a sandbox
  - daytona info - Get sandbox info
  - daytona list - List sandboxes
  - daytona login - Log in to Daytona
  - daytona logout - Logout from Daytona
  - daytona mcp - Manage Daytona MCP Server
  - daytona organization - Manage Daytona organizations
  - daytona preview-url - Get signed preview URL for a sandbox port
  - daytona snapshot - Manage Daytona snapshots
  - daytona ssh - SSH into a sandbox
  - daytona start - Start a sandbox
  - daytona stop - Stop a sandbox