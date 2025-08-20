# -*- mode: ruby -*-
# vi: set ft=ruby :

Vagrant.configure("2") do |config|

  # The Central SIEM VM
  config.vm.define "siem" do |siem|
    siem.vm.box = "generic/ubuntu2204"
    siem.vm.hostname = "siem"
    siem.vm.network :private_network, ip: "192.168.56.10"
    siem.vm.provider "virtualbox" do |vb|
      vb.memory = 4096
      vb.cpus = 2
    end
    siem.vm.provision "shell", path: "provision-siem.sh"
  end

  # The first Sensor VM
  config.vm.define "sensor1" do |sensor1|
    sensor1.vm.box = "generic/ubuntu2204"
    sensor1.vm.hostname = "sensor1"
    sensor1.vm.network :private_network, ip: "192.168.56.20"
    sensor1.vm.provider "virtualbox" do |vb|
      vb.memory = 1024
      vb.cpus = 1
    end
    sensor1.vm.provision "shell", path: "provision-sensor.sh", args: "192.168.56.10"
  end

  # The second Sensor VM
  config.vm.define "sensor2" do |sensor2|
    sensor2.vm.box = "generic/ubuntu2204"
    sensor2.vm.hostname = "sensor2"
    sensor2.vm.network :private_network, ip: "192.168.56.21"
    sensor2.vm.provider "virtualbox" do |vb|
      vb.memory = 1024
      vb.cpus = 1
    end
    sensor2.vm.provision "shell", path: "provision-sensor.sh", args: "192.168.56.10"
  end
end
