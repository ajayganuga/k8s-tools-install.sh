#!/bin/bash

set -e

echo "==============================="
echo "Installing kubectl and eksctl"
echo "==============================="

# Install kubectl
echo "Installing kubectl..."
curl -LO "https://dl.k8s.io/release/$(curl -L -s https://dl.k8s.io/release/stable.txt)/bin/linux/amd64/kubectl"

chmod +x kubectl
sudo mv kubectl /usr/local/bin/

echo "kubectl installed successfully."

# Install eksctl
echo "Installing eksctl..."
ARCH=amd64
PLATFORM=$(uname -s)_$ARCH

curl -sLO "https://github.com/eksctl-io/eksctl/releases/latest/download/eksctl_${PLATFORM}.tar.gz"

tar -xzf eksctl_${PLATFORM}.tar.gz

sudo mv eksctl /usr/local/bin/

rm -f eksctl_${PLATFORM}.tar.gz

echo "eksctl installed successfully."

echo
echo "Installed Versions:"
kubectl version --client
eksctl version

echo
echo "Installation completed successfully."