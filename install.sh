#!/usr/bin/env bash

# Installing libvirt dependencies:

sudo apt install -y -q \
  qemu-system \
  build-essential \
  virt-manager \
  libvirt-daemon \
  libvirt-dev

# Installing virtualbox: 

sudo apt install virtualbox

# Installing Vagrant:

wget -O - https://apt.releases.hashicorp.com/gpg | sudo gpg --dearmor -o /usr/share/keyrings/hashicorp-archive-keyring.gpg

echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/hashicorp-archive-keyring.gpg] https://apt.releases.hashicorp.com $(grep -oP '(?<=UBUNTU_CODENAME=).*' /etc/os-release || lsb_release -cs) main" | sudo tee /etc/apt/sources.list.d/hashicorp.list

sudo apt update && sudo apt install vagrant

# Installing Vagrant plugins:

vagrant plugin install vagrant-libvirt
vagrant plugin install vagrant-proxmox
