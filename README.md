# Vagrant Setup

A Vagrant installer for debian-based linux distributions with Vagrantfile examples. 

## Prerequisites

In order to use Vagrant, the host machine must have virtualization technology to be capable of running hardware accelerated KVMs. To confirm the compatibility of your system, install cpu-checker

```
sudo apt install cpu-checker
```

and run

```
sudo kvm-ok
```

## Instructions

To install Vagrant and its dependencies, use the script: 

```
./install
```

## Vagrant Boxes

Similar to a container image, a Vagrant box is a base image used to spin up reproducible virtual environments. The list of available boxes and their compatible VM providers can be found in the [Vagrant Public Registry](https://portal.cloud.hashicorp.com/vagrant/discover).

Downloaded boxes are stored in ~/.vagrant.d/boxes, and are managed using the following commands [1]:

1) Adds a box to your local box repository
```
# Replace <box_name> by the correct box name (e.g., ubuntu/trusty64)
vagrant box add <box_name>
```

2) Lists all boxes in your local box repository
```
vagrant box list
```

3) Checks if any boxes in your local box repository are outdated
```
vagrant box outdated
```

4) Updates a box to a new version
```
# Replace <box_name> by the correct box name (e.g., ubuntu/trusty64)
vagrant box update <box_name>
```

5) Removes outdated boxes
```
vagrant box update prune
```

6) Removes a box from your local box repository
```
# Replace <box_name> by the correct box name (e.g., ubuntu/trusty64)
vagrant box remove <box_name>
```

## Vagrantfiles

The primary function of the Vagrantfile is to describe the type of machine required for a project, and how to configure and provision these machines. Vagrant commands for VM lifecycle management include [1]: 

1) Initialize a new Vagrant environment and by creating a Vagrantfile: 
```
vagrant init
```

2) Create and configure the guest machine as specified by the Vagrantfile:
```
vagrant up
```

3) Stops the guest machine:
```
vagrant halt
```

4) Suspends the guest machine:
```
vagrant suspend
```

5) Resumes a suspended guest machine:
```
vagrant resume
```

6) Reloads the guest machine by restarting it:
```
vagrant reload
```

7) Stops and deletes all traces of the guest machine:
```
vagrant destroy
```

8) Shows the status of the current Vagrant environment: 
```
vagrant status
```

### Note about using libvirt as VM Provider

To manage VMs using libvirt, you must previously have the *libvirtd* service started,

```
sudo systemctl start libvirtd
```

After this, you can manage the VMs' lifecycle as indicated above. 

Finally, once VMs become no longer needed and are destroyed, stop the *libvirtd* service:

```
sudo systemctl stop libvirtd
```

## Connecting to a VM via SSH

To enter a guest machine using SSH, do:

```
vagrant ssh
```

By default, the guest machine will run SSH on port 22. However, if Vagrant detects a forwarded port to port 22 (e.g., port 4567), and there is no other way to talk to the guest, Vagrant will attempt to use this port. 

## Port Forwarding

To make applications from the guest machine accessible from the host machine, port forwarding is used. It is possible to map a port from the host machine to a port from the guest machine adding the following instruction to the Vagrantfile:

```
# Replace <guest_port_number> by the guest port number (e.g., 80), 
# and <host_port_number> by the host port number (e.g., 8080). 
config.vm.network "forwarded_port", guest <guest_port_number>, host <host_port_number>
```

If the host port is busy, using the autocorrection option enables Vagrant to choose any port in the range between ports 2200 and 2250, or in a settled custom range [2]:

```
# Replace <guest_port_number> by the guest port number (e.g., 80), 
# <host_port_number> by the host port number (e.g., 8080). 
# <port_lower_limit> by the lower end limit port number (e.g., 2000).  
# <port_higher_limit> by the higher end limit port number (e.g., 5000).  
config.vm.network "forwarded_port", guest <guest_port_number>, host <host_port_number>, auto_correct: true
config.vm.usable_port_range = (<port_lower_limit>..<port_higher_limit>)
```

## Folder Synchronization

By default, the folder with the Vagrantfile in the host machine is automatically shared with the guest machine it describes (these shared files can be found in */vagrant* on the guest machine). However, Vagrant also allows folder synchronization using custom paths. For that, add the following line to the Vagrantfile [3]:

```
# Replace <host_folder_path> by the path in the host machine to the folder to be shared.
# Replace <guest_folder_path> by the path in the guest machine to the folder to be shared.
config.vm.synched_folder "<host_folder_path>", "<guest_folder_path>"
```

Note: The shared folders must be created in advance both in the host machine and the guest machine.

## Troubleshooting

Some quick troubleshoots for typical errors while using Vagrant are presented bellow [4]: 

*VT-x is being used by another hypervisor* or *VERR_VMX_IN_VMX_ROOT_MODE*: the KVM kernel modules are loaded and hold the CPU virtualization extensions. Unload them with sudo modprobe -r kvm_intel kvm (or kvm_amd kvm on AMD), then run vagrant up again. Stop any running KVM or libvirt VMs first.

*The vboxdrv kernel module is not loaded*: with Secure Boot enabled, the unsigned DKMS module is rejected. Run sudo dpkg-reconfigure virtualbox-dkms, set a MOK password when prompted, reboot and enroll the key in the blue MOK Manager screen.

*The IP address configured for the host-only network is not within the allowed ranges*: use an address in 192.168.56.0/21, or list additional ranges in /etc/vbox/networks.conf.

*Port collision on 8080*: another process or VM already uses the host port. Change host: in the Vagrantfile or add auto_correct: true to the forwarded_port line.

## References

[1] Automation Step by Step, 2 | Getting started with Vagrant Setup for beginners, available at https://www.youtube.com/watch?v=7DLfOGt8YvA&list=PLhW3qG5bs-L9S272lwi9encQOL9nMOnRa&index=2 (accessed in 14/12/2026). 

[2] Automation Step by Step, 5 | Access Virtual Machine from Host Machine using Vagrant Port Forwarding, available at https://www.youtube.com/watch?v=Q6qL2tU1d-8&list=PLhW3qG5bs-L9S272lwi9encQOL9nMOnRa&index=5 (accessed in 23/12/2026). 

[3] Automation Step by Step, 6 | Step-by-Step Guide to Share folder between HOST and GUEST VM in Vagrant, available at https://www.youtube.com/watch?v=qKyqv4G64Yc&list=PLhW3qG5bs-L9S272lwi9encQOL9nMOnRa&index=6 (accessed in 23/12/2026). 

[4] CubePath, How to Use Vagrant with VirtualBox on Ubuntu 24.04, available at https://cubepath.com/docs/automation-and-iac/vagrant-for-development-environments (accessed in 14/12/2026).
