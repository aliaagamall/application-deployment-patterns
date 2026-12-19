#!/usr/bin/env bash
set -euo pipefail

sudo apt-get update

sudo apt-get install -y \
  openjdk-21-jre-headless \
  tomcat9

sudo sed -i \
  's/port="8080" protocol="HTTP\/1.1"/port="8081" protocol="HTTP\/1.1"/' \
  /etc/tomcat9/server.xml

if ! grep -q 'port="8081" protocol="HTTP/1.1"' /etc/tomcat9/server.xml; then
  echo "ERROR: Tomcat connector port was not updated."
  exit 1
fi

sudo systemctl enable tomcat9
sudo systemctl restart tomcat9

sudo systemctl is-active tomcat9
