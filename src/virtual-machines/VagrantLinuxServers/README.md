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

## ubuntu-wordpress-setup

Spins up an Ubuntu 22.04 LTS VM using VMware Desktop and automatically installs a full WordPress stack (Apache, MySQL, PHP) with the site configured and ready to use on first boot.

> Based on the official Ubuntu guide: [Install and Configure WordPress](https://ubuntu.com/tutorials/install-and-configure-wordpress#1-overview)

**What it provisions:**
- Ubuntu 22.04 LTS (Jammy) base image
- 2 vCPUs, 2 GB RAM
- Apache (`apache2`) with `mod_rewrite` enabled
- MySQL database with a dedicated WordPress user
- PHP and all WordPress-required extensions
- WordPress downloaded, extracted, and configured via `wp-config.php`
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
```

### centos-web-setup

```bash
cd DevOps.Toolbox/src/virtual-machines/VagrantLinuxServers/centos-web-setup
vagrant up
```

Vagrant will download the box (first run only), boot the VM, and run the provisioning script automatically. Then open your browser at:
```
http://localhost:8080
```

### ubuntu-wordpress-setup

```bash
cd DevOps.Toolbox/src/virtual-machines/VagrantLinuxServers/ubuntu-wordpress-setup
vagrant up
```

Once provisioning completes, open your browser at:
```
http://localhost:8080
```
You'll be taken to the WordPress setup wizard to finish configuring your site (site title, admin user, etc.).

---

**Common commands (apply to both environments):**

```bash
vagrant ssh       # SSH into the running VM
vagrant halt      # Shut down the VM
vagrant destroy   # Tear down the VM and free disk space
```

---

## Result

### centos-web-setup
![Site loaded in browser](centos-web-setup/assets/snapshot.png)
![Site loaded in browser](centos-web-setup/assets/snapshot2.png)
