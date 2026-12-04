#!/bin/bash
# Inclui o node no cluster Swarm como worker
set -e

if [ ! -f /vagrant/join-worker.sh ]; then
  echo "Arquivo /vagrant/join-worker.sh não encontrado. Suba o master primeiro (vagrant up master)."
  exit 1
fi

if ! docker info 2>/dev/null | grep -q "Swarm: active"; then
  bash /vagrant/join-worker.sh
fi
echo "$(hostname) incluído no cluster como worker."
