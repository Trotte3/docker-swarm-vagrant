# 🐳 Cluster Docker Swarm Local com Vagrant

Projeto da **Formação Docker Fundamentals** da [DIO](https://www.dio.me/).

Cria automaticamente, com o **Vagrant** e o **VirtualBox**, um cluster **Docker Swarm** com 4 máquinas virtuais, sem nenhuma configuração manual.

## 🖥️ Máquinas do cluster

| VM | IP fixo | Papel no Swarm |
|----|---------|----------------|
| master | 10.10.10.100 | Manager |
| node01 | 10.10.10.101 | Worker |
| node02 | 10.10.10.102 | Worker |
| node03 | 10.10.10.103 | Worker |

Todas usam Ubuntu 22.04 (`ubuntu/jammy64`), 1 CPU, 1 GB de RAM e já vêm com o **Docker instalado**.

## 📁 Arquivos

| Arquivo | Função |
|---------|--------|
| `Vagrantfile` | Define as 4 VMs (nome, IP fixo, memória, CPU) e os scripts de provisionamento |
| `docker.sh` | Instala o Docker em todas as VMs |
| `master.sh` | Executa `docker swarm init` no master e salva o comando de entrada dos workers em `/vagrant/join-worker.sh` |
| `worker.sh` | Executa o comando de join para incluir cada node como **worker** |

### Como os workers entram no cluster
A pasta do projeto é compartilhada com todas as VMs em `/vagrant`. O master grava ali o comando `docker swarm join --token ...` e cada node o executa durante o provisionamento. O Vagrant sobe as máquinas na ordem em que foram definidas (master primeiro), então o token já existe quando os nodes são criados.

## ▶️ Como executar

Pré-requisitos: **VirtualBox** e **Vagrant** instalados.

```bash
git clone https://github.com/Trotte3/docker-swarm-vagrant.git
cd docker-swarm-vagrant
vagrant up
```

## ✅ Como conferir

```bash
vagrant ssh master
docker node ls
```

Saída esperada (resumida):

```
HOSTNAME   STATUS    AVAILABILITY   MANAGER STATUS
master     Ready     Active         Leader
node01     Ready     Active
node02     Ready     Active
node03     Ready     Active
```

Teste rápido com um serviço replicado no cluster:

```bash
docker service create --name web --replicas 4 -p 80:80 nginx
docker service ps web
```

## 🧹 Para desligar ou remover

```bash
vagrant halt      # desliga as VMs
vagrant destroy -f  # remove as VMs
```

## 🛠️ Tecnologias

Vagrant · VirtualBox · Docker · Docker Swarm · Shell Script · Ubuntu
