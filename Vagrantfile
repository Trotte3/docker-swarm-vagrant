# -*- mode: ruby -*-
# vi: set ft=ruby :

# Cluster Docker Swarm local: 1 manager (master) + 3 workers (node01..node03)

machines = {
  "master" => { "memory" => "1024", "cpu" => "1", "ip" => "100", "image" => "ubuntu/jammy64" },
  "node01" => { "memory" => "1024", "cpu" => "1", "ip" => "101", "image" => "ubuntu/jammy64" },
  "node02" => { "memory" => "1024", "cpu" => "1", "ip" => "102", "image" => "ubuntu/jammy64" },
  "node03" => { "memory" => "1024", "cpu" => "1", "ip" => "103", "image" => "ubuntu/jammy64" }
}

Vagrant.configure("2") do |config|
  machines.each do |name, conf|
    config.vm.define name do |machine|
      machine.vm.box = conf["image"]
      machine.vm.hostname = name
      machine.vm.network "private_network", ip: "10.10.10.#{conf["ip"]}"

      machine.vm.provider "virtualbox" do |vb|
        vb.name = name
        vb.memory = conf["memory"]
        vb.cpus = conf["cpu"]
      end

      # Docker instalado em todas as máquinas
      machine.vm.provision "shell", path: "docker.sh"

      if name == "master"
        # master inicia o Swarm como manager e gera o comando de entrada dos workers
        machine.vm.provision "shell", path: "master.sh"
      else
        # nodes entram no Swarm como workers
        machine.vm.provision "shell", path: "worker.sh"
      end
    end
  end
end
