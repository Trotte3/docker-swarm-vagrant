#!/bin/bash
# Instala o Docker (script oficial) e libera o usuário vagrant para usá-lo
set -e
curl -fsSL https://get.docker.com | sh
usermod -aG docker vagrant
systemctl enable --now docker
