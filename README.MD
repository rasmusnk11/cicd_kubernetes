# Prerequisites

This Ansible playbook sets up:
- Gitea
- Drone CI
- Harbor
- Kubernetes cluster 
- argocd <br> 

The playbook is designed for **Rocky Linux 10**. <br>
The setup uses a NFS server to store persistent data.

---
# DNS Requirements

The domain name can be `.local`. You must use a valid domain such as:

- `.com`
- `.net`
- `.org`

An external DNS server is required for name resolution, and the fully qualified domain names (FQDNs) must be configured in DNS before running the playbook.

---
# TLS Certificates

Drone, Gitea, Harbor and argocd are configured to use HTTPS. 

Certificate files must be placed in the following directory: <br>

```bash
cert/
```

The certificate filenames must match the configured hostnames.<br>

The Root CA certificate must also be added to the operating system's trusted root certificate store.<br>

--- 
# Configuration
Before running the ansible playbook, you must fill in the required variables in:
```
vars.yaml, hosts
``` 
Update all variables to match your environment before executing the playbook.<br>
Metallb is been setup, so argocd and test pod can be access.

---
# Install kubernetes core for ansible
To install kubernetees.core module run
```
ansible-galaxy collection install kubernetes.core
ansible-galaxy collection install community.general
```
---
# Verify
In the verification phase, it will install `kubectl`, and it expects a Debian-based system (APT package manager).

---
# Run playbook
```
ansible-playbook -i hosts sites.yaml --ask-become-pass
```