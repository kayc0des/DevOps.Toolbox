# ⚙️ DevOps.Toolbox

> A hands-on repository for learning and practising core DevOps engineering concepts — from infrastructure provisioning to data formats and beyond.

---

## 🗂 What's Inside

```
DevOps.Toolbox/
├── src/
│   ├── virtual-machines/        # VM provisioning with Vagrant
│   │   └── VagrantLinuxServers/
│   │       ├── centos-web-setup/     # AlmaLinux 9 + Apache static site
│   │       ├── ubuntu-wordpress-setup/ # Ubuntu 22.04 + WordPress stack
│   │       └── multivm/              # 3-VM architecture (API + Web + DB)
│   └── data-formats/            # Data format references
│       └── json-vs-yaml/        # JSON vs YAML side-by-side comparison
└── .claude/
    └── skills/                  # Claude Code custom skills
```

---

## 📦 Modules

### 🖥️ Virtual Machines
> **Stack:** ![Vagrant](https://img.shields.io/badge/Vagrant-1868F2?style=flat&logo=vagrant&logoColor=white) ![VMware](https://img.shields.io/badge/VMware-607078?style=flat&logo=vmware&logoColor=white) ![Linux](https://img.shields.io/badge/Linux-FCC624?style=flat&logo=linux&logoColor=black)

Automated VM provisioning using Vagrant and VMware Desktop. Each environment spins up and self-configures on `vagrant up` — no manual installation steps.

| Environment | OS | Stack | Access |
|---|---|---|---|
| `centos-web-setup` | AlmaLinux 9 | Apache + static site | `http://localhost:8080` |
| `ubuntu-wordpress-setup` | Ubuntu 22.04 | Apache + MySQL + PHP + WordPress | `http://localhost:8080` |
| `multivm` | Ubuntu 22.04 (×3) | FastAPI + React + PostgreSQL | `8080` / `8081` / `5432` |

**multivm network layout:**

```
┌─────────────────┐     ┌─────────────────┐     ┌─────────────────┐
│   apiserver     │     │    webapp       │     │   dbserver      │
│  192.168.56.10  │     │  192.168.56.11  │     │  192.168.56.12  │
│                 │     │                 │     │                 │
│  FastAPI        │◄────│  React (Vite)   │     │  PostgreSQL     │
│  Nginx proxy    │     │  Nginx          │────►│  appdb          │
└─────────────────┘     └─────────────────┘     └─────────────────┘
```

---

### 📄 Data Formats
> **Formats:** ![JSON](https://img.shields.io/badge/JSON-000000?style=flat&logo=json&logoColor=white) ![YAML](https://img.shields.io/badge/YAML-CB171E?style=flat&logo=yaml&logoColor=white)

Reference material for understanding data formats used throughout DevOps tooling.

| Topic | Description |
|---|---|
| `json-vs-yaml` | Side-by-side comparison using a real DaVinci Resolve project config |

---

## 🚀 Getting Started

### Prerequisites

| Tool | Purpose |
|---|---|
| [Vagrant](https://www.vagrantup.com/downloads) | VM lifecycle management |
| [VMware Desktop](https://www.vmware.com/products/desktop-hypervisor.html) | Hypervisor |
| [Vagrant VMware Plugin](https://developer.hashicorp.com/vagrant/docs/providers/vmware) | Vagrant ↔ VMware bridge |

### Spin up a VM

```bash
# Clone the repo
git clone <repo-url>
cd DevOps.Toolbox

# Single VM
cd src/virtual-machines/VagrantLinuxServers/centos-web-setup
vagrant up

# Multi-VM (all three)
cd src/virtual-machines/VagrantLinuxServers/multivm
vagrant up

# Multi-VM (one at a time)
vagrant up apiserver
vagrant up webapp
vagrant up dbserver
```

### Common Vagrant commands

```bash
vagrant ssh <name>    # SSH into a VM
vagrant halt <name>   # Shut it down
vagrant destroy <name> # Tear it down and free disk space
vagrant status        # Check what's running
```

---

## 🧠 Why This Exists

In production, infrastructure is never configured by hand. You define the desired state in code and tooling applies it — consistently, every time. This repo is a local sandbox for practising exactly that.

The concepts here map directly to real-world tools at scale:

| Here | At Scale |
|---|---|
| Vagrant + shell scripts | Terraform + Ansible |
| VMware Desktop | AWS / GCP / Azure |
| Static IPs in Vagrantfile | Service discovery / DNS |
| `provision.sh` | Cloud-init / User data scripts |

---

## 🤖 Claude Skills

This repo includes custom Claude Code skills under `.claude/skills/`:

| Skill | Description |
|---|---|
| `commit-message` | Generates a scoped commit message from staged changes |
| `pull-request` | Generates a full PR title and description from branch diff |
