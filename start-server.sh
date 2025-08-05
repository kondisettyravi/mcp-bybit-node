#!/bin/bash

# Bybit MCP Server Startup Script
cd "$(dirname "$0")"

# Load environment variables from .env file if it exists
if [ -f ".env" ]; then
    echo "Loading environment variables from .env file..."
    export $(cat .env | grep -v '^#' | xargs)
else
    echo "Warning: .env file not found. Using default/environment values."
fi

# Set default values if not already set
export ACCESS_KEY="${ACCESS_KEY:-DzSAFowGx6eUexreBJ}"
export SECRET_KEY="${SECRET_KEY:-jTgg4vkXBEYJAljW7kqpNI0QzL1EdhBZCs4x}"
export DEMO="${DEMO:-true}"

echo "Starting Bybit MCP Server..."
echo "Demo mode: $DEMO"
echo "Access key: ${ACCESS_KEY:0:10}..."

# Start the MCP server
exec node dist/index.js
