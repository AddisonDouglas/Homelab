# Homelab

I'm building a small private cloud at home, on two ordinary PCs. It will run services my family
uses, such as movie streaming, photo backup and a password manager. It's also how I'm learning the
tools companies use to run their own infrastructure.

The main idea is **infrastructure as code**. Instead of setting up servers by hand, I describe what I
want in the files in this repo, and tools build it from that description. Changes are tracked, and
the setup can be rebuilt from scratch.

> **Status: in progress.** The code that creates the servers is written and checked, but hasn't been
> run for real yet. I'm now writing the part that turns those servers into a working cluster.

## How it fits together

```mermaid
flowchart TD
    code["This repo<br/>describes the whole setup"] -->|Terraform| pve["Server 1 (main)"]
    code -->|Terraform| black["Server 2"]
    pve --> n1["Virtual machine 1"]
    pve --> n2["Virtual machine 2"]
    black --> n3["Virtual machine 3"]
    n1 --> k8s["Kubernetes cluster<br/>runs the apps"]
    n2 --> k8s
    n3 --> k8s
    k8s --> apps["Streaming, photos, passwords, monitoring"]
    nas["Storage server<br/>media and backups"] --- k8s
```

1. **Two physical servers** are each split into several virtual machines.
2. **Three of those virtual machines form a cluster**, a group that works as one system. I can update
   them one at a time without taking the apps offline.
3. **The apps run on the cluster**, which restarts them if they crash.
4. **A separate storage server** will hold the large files and backups.

## Where it is now

| Stage | What it means | Status |
|---|---|---|
| 1. Servers | Two PCs set up to run virtual machines | Done |
| 2. Virtual machines as code | Terraform describes the machines, disks and network | Written and checked, not yet run |
| 3. Cluster | Turn the virtual machines into a Kubernetes cluster | **Working on this now** |
| 4. Automatic deployment | Changes pushed to this repo roll out by themselves | Planned |
| 5. Platform | Secure web access, storage, backups and security rules | Planned |
| 6. Apps and monitoring | The services themselves, plus dashboards and alerts | Planned |
| Storage server | Parts chosen, not built yet | Planned |

## Tools

| Tool | What it does here | Status |
|---|---|---|
| **Proxmox** | Runs the virtual machines on each physical server | In use |
| **Terraform** | Creates the virtual machines from code | In use |
| **Talos Linux** | A minimal, locked-down operating system made only for Kubernetes | In progress |
| **Kubernetes** | Runs the apps and keeps them running | In progress |
| **Cilium** | Handles networking and firewall rules between apps | Next |
| **Flux** | Watches this repo and applies changes to the cluster (GitOps) | Planned |
| **Traefik** | Sends web traffic to the right app over HTTPS | Planned |
| **Longhorn, CloudNativePG** | Storage and databases | Planned |
| **Prometheus, Grafana, Loki** | Metrics, dashboards and logs | Planned |
| **Ansible** | Configures the machines that aren't part of the cluster | Planned |

## What it will run

- **Jellyfin:** a private streaming service for our own movies and shows
- **Immich:** photo backup, similar to Google Photos
- **Nextcloud:** file storage, similar to Google Drive
- **Vaultwarden:** a password manager
- **A game server**, which already runs on its own virtual machine

## Some decisions and why

- **Three cluster machines, not two.** The cluster needs a majority of its machines to agree before it
  makes changes. With two, losing either one stops it. With three, it can lose one.
- **What it can't survive.** Two of the three machines share the main server, so if that server fails,
  the cluster stops. Avoiding that takes a third physical server, so I've accepted it for now.
- **Versions chosen to work together.** I'm using Kubernetes 1.36 rather than the newer 1.37, because
  the networking tool is only officially tested up to 1.36.
- **Sized from measurements.** The game server used about three times the memory I'd estimated, so I
  moved memory between the servers and put off a second, practice cluster.

## What's in this repo

```
terraform/
├── main.tf                     Connects the modules below
├── variables.tf                The settings the code accepts
├── terraform.tfvars.example    Template for those settings, with no real values
└── modules/
    ├── pve_host/               Storage on the physical servers
    ├── images/                 Operating system downloads
    └── talos_cluster/          The cluster's virtual machines
```

Passwords, keys and my real settings are kept out of this repo.
