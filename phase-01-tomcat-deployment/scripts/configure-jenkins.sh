#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
PLUGIN_FILE="$SCRIPT_DIR/../jenkins/plugins.txt"
CASC_FILE="$SCRIPT_DIR/../jenkins/jenkins.yaml"

sudo apt-get update

sudo apt-get install -y \
  fontconfig \
  openjdk-21-jre \
  curl

sudo install -d -m 0755 /etc/apt/keyrings

sudo curl -fsSL \
  https://pkg.jenkins.io/debian-stable/jenkins.io-2026.key \
  -o /etc/apt/keyrings/jenkins-keyring.asc

echo "deb [signed-by=/etc/apt/keyrings/jenkins-keyring.asc] https://pkg.jenkins.io/debian-stable binary/" \
  | sudo tee /etc/apt/sources.list.d/jenkins.list > /dev/null

sudo apt-get update
sudo apt-get install -y jenkins

sudo systemctl enable jenkins
sudo systemctl stop jenkins

sudo jenkins-plugin-cli \
  --plugin-file "$PLUGIN_FILE" \
  --plugin-download-directory /var/lib/jenkins/plugins

sudo chown -R jenkins:jenkins /var/lib/jenkins/plugins

sudo install -d -m 0755 /etc/jenkins
sudo install -m 0644 "$CASC_FILE" /etc/jenkins/jenkins.yaml

sudo install -d -m 0755 /etc/systemd/system/jenkins.service.d

sudo tee /etc/systemd/system/jenkins.service.d/casc.conf > /dev/null <<'EOF'
[Service]
Environment="CASC_JENKINS_CONFIG=/etc/jenkins/jenkins.yaml"
EOF

sudo systemctl daemon-reload
sudo systemctl restart jenkins

sudo systemctl is-active jenkins
