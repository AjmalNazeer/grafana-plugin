#!/bin/bash
# setup-imonitor-model.sh
# Run this ONCE after `docker compose up` to build the Imonitor model
# Usage: bash setup-imonitor-model.sh

set -e

CONTAINER="imonitor-ollama"
MODEL_NAME="imonitor"

echo "──────────────────────────────────────────"
echo " Imonitor AI — Model Setup"
echo "──────────────────────────────────────────"

# 1. Wait for Ollama to be ready
echo "→ Waiting for Ollama to start..."
until docker exec "$CONTAINER" ollama list > /dev/null 2>&1; do
  sleep 2
  echo "  still waiting..."
done
echo "✓ Ollama is up"

# 2. Pull the base model
echo "→ Pulling llama3.2 base model (this may take a few minutes)..."
docker exec "$CONTAINER" ollama pull llama3.2
echo "✓ Base model ready"

# 3. Create the custom Imonitor model from Modelfile
echo "→ Building imonitor model from Modelfile..."
docker exec "$CONTAINER" ollama create "$MODEL_NAME" -f /tmp/Modelfile
echo "✓ imonitor model created"

# 4. Verify
echo ""
echo "→ Installed models:"
docker exec "$CONTAINER" ollama list

echo ""
echo "──────────────────────────────────────────"
echo " Done! Your model is ready."
echo ""
echo " In Grafana datasource config set:"
echo "   Ollama URL  : http://ollama:11434"
echo "   Model       : imonitor"
echo "──────────────────────────────────────────"
