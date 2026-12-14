# Vagrant Linux Servers

A collection of Vagrant configurations for provisioning Linux VMs locally. Each subfolder is a self-contained environment that spins up and configures a server automatically — no manual installation steps required.

---

## Why This Matters

In real infrastructure work, servers are never configured by hand. You define the desired state in code, and tooling applies it — consistently, every time, on any machine. Learning Vagrant gives you a low-stakes local environment to practice exactly that: writing provisioning scripts, understanding how Linux services are configured, and verifying that your automation actually works before it touches a real server.

This is the foundation of Infrastructure as Code (IaC). The same thinking applies at scale with tools like Terraform, Ansible, and Kubernetes.

---

## centos-web-setup

Spins up an AlmaLinux 9 VM (RHEL-compatible) using VMware Desktop and automatically deploys a static Apache website inside it.

**What it provisions:**
- AlmaLinux 9 base image (RHEL-compatible, ARM64-friendly)
- 2 vCPUs, 2 GB RAM
- Apache (`httpd`) web server
- A static website template deployed to `/var/www/html/`
- Firewall disabled so HTTP traffic flows without extra config
- Port forwarding: host `8080` → guest `80`

---

## Prerequisites

- [Vagrant](https://www.vagrantup.com/downloads)
- [VMware Desktop](https://www.vmware.com/products/desktop-hypervisor.html) + [Vagrant VMware plugin](https://developer.hashicorp.com/vagrant/docs/providers/vmware)

---

## Usage

**Clone the repo:**
```bash
git clone <repo-url>
cd DevOps.Toolbox/src/virtual-machines/VagrantLinuxServers/centos-web-setup
```

**Start the VM:**
```bash
vagrant up
```
Vagrant will download the box (first run only), boot the VM, and run the provisioning script automatically.

**Test the site:**

Open your browser and go to:
```
http://localhost:8080
```
You should see the deployed website served by Apache inside the VM.

**SSH into the VM (optional):**
```bash
vagrant ssh
```

**Stop the VM:**
```bash
vagrant halt
```

**Destroy the VM and clean up:**
```bash
vagrant destroy
```

---

## Result

![Site loaded in browser](centos-web-setup/assets/snapshot.png)
![Site loaded in browser](centos-web-setup/assets/snapshot2.png)
