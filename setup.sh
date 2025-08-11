# Set environment variable to allow external connections
export OLLAMA_HOST=0.0.0.0:11434

# Or create/edit systemd service file (Linux):
sudo mkdir -p /etc/systemd/system/ollama.service.d
echo '[Service]
Environment="OLLAMA_HOST=0.0.0.0:11434"' | sudo tee /etc/systemd/system/ollama.service.d/override.conf

# Reload and restart service
sudo systemctl daemon-reload
sudo systemctl restart ollama
