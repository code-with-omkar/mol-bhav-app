#!/usr/bin/env bash
# One-time setup of a fresh Ubuntu LTS server for MolBhav. Safe to run again.
# Run as a non-root sudo user who already signs in with an SSH key:  bash server-setup.sh
set -euo pipefail

[ "$(id -u)" -ne 0 ] || { echo "Run as your sudo user, not as root."; exit 1; }
[ -s "$HOME/.ssh/authorized_keys" ] || { echo "Add your SSH public key first, or you could be locked out."; exit 1; }

sudo apt-get update
sudo apt-get upgrade -y
sudo apt-get install -y ca-certificates curl nginx ufw unattended-upgrades

# Docker and Docker Compose from Docker's own repository.
if ! command -v docker >/dev/null; then
  sudo install -m 0755 -d /etc/apt/keyrings
  sudo curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc
  . /etc/os-release
  echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.asc] https://download.docker.com/linux/ubuntu $VERSION_CODENAME stable" |
    sudo tee /etc/apt/sources.list.d/docker.list >/dev/null
  sudo apt-get update
  sudo apt-get install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
fi
sudo usermod -aG docker "$USER"

# Only SSH and the web ports are reachable.
sudo ufw allow OpenSSH
sudo ufw allow 80/tcp
sudo ufw allow 443/tcp
sudo ufw --force enable

# SSH keys only.
printf 'PasswordAuthentication no\nPermitRootLogin no\n' | sudo tee /etc/ssh/sshd_config.d/00-molbhav.conf >/dev/null
sudo sshd -t
sudo systemctl reload ssh

# Swap, so a 2 to 4 GB machine survives the database restore and image builds.
if ! swapon --show | grep -q .; then
  sudo fallocate -l 2G /swapfile
  sudo chmod 600 /swapfile
  sudo mkswap /swapfile
  sudo swapon /swapfile
  echo '/swapfile none swap sw 0 0' | sudo tee -a /etc/fstab >/dev/null
fi

sudo install -d -m 755 /etc/ssl/cloudflare
echo "Done. Sign out and in again so Docker works without sudo."
