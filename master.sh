#!/bin/bash
# Inicializa o cluster Swarm no master (manager) e salva o comando de join dos workers
set -e
MANAGER_IP="10.10.10.100"

if ! docker info 2>/dev/null | grep -q "Swarm: active"; then
  docker swarm init --advertise-addr "$MANAGER_IP"
fi

# A pasta /vagrant é compartilhada entre todas as VMs
docker swarm join-token worker | grep "docker swarm join" | sed 's/^ *//' > /vagrant/join-worker.sh
chmod +x /vagrant/join-worker.sh
echo "Swarm iniciado. Comando de join salvo em /vagrant/join-worker.sh"
