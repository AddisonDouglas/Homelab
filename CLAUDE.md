# Homelab — start here

This is the user's homelab infrastructure repo: Proxmox VMs built with Terraform, Talos Kubernetes,
and later GitOps with Flux. Read these before doing anything:

| File | What it holds |
|------|---------------|
| `docs/STATUS.md` | **Where we are right now**: what's done, what's in progress, known bugs in the current code, next steps |
| `docs/PLAN.md` | The target architecture and the bootstrap sequence (steps 1–5 plus a future track) |
| `docs/SERVICES.md` | The list of services the user wants to host, grouped, with notes. **It's a wishlist of ideas, not a commitment** |
| `docs/DECISIONS.md` | Decisions made, issues found in the plan, and open questions waiting on the user |

## Repo layout (current)

```
Homelab/                 <- git root (branch `terraform`, default branch `main`)
├── CLAUDE.md
├── docs/                <- gitignored by the user's choice; local only
└── terraform/           <- root module; see docs/STATUS.md for the file breakdown
    ├── modules/pve_host/       lvmthin storage definitions (cluster-wide PVE storage config)
    ├── modules/images/         Talos + Ubuntu image downloads per PVE node
    ├── modules/talos_cluster/  VMs for one cluster (called per entry in var.clusters)
    ├── terraform.tfvars        GITIGNORED: real values + Proxmox token/password
    └── terraform.tfvars.example  placeholders only. Never put real IPs, names or secrets in it
```

**Everything lives in this one mono repo**: Terraform, Ansible, Flux manifests, tests and docs (D10).
The target layout (`terraform/`, `ansible/`, `kubernetes/`, `tests/`) is in `docs/PLAN.md`. `terraform/` exists;
the other folders get created when we reach those steps.

## Rules for working here

- **Secrets:** `*.tfvars` is gitignored. Never print, commit or copy the values from `terraform.tfvars`.
  Redact them when you show the file.
- **Don't run `terraform apply` or `destroy`** unless the user asks for it. `init`, `validate`, `fmt` and `plan` are fine.
- **Don't commit or push** unless the user asks.
- **Keep the docs current.** When a step is finished, a decision is made or a question is answered,
  update `docs/STATUS.md` and `docs/DECISIONS.md` in the same change. They are the memory between sessions.
- Physical hosts are referred to by their Proxmox node names. **Don't mix them up (it happened once):**
  - `pve` = "Silver": the **strong, primary** host. i7-8700 with QuickSync, 31 GB, NVMe, GTX 1060 (unused), optical drive
  - `black` = "Older": the **weak, secondary** host. i7-4770, 15.5 GB, two SATA SSDs
- The NAS isn't built yet. Placeholder IP is **192.168.1.20** on the normal LAN. There is **no separate storage network** (D22).
- The two clusters are `prod` (the real service for family) and `lab` (disposable, for learning).
- The user is building this partly to learn (Talos, Flux, Cilium, CNPG, observability). When you suggest
  something simpler, say what learning it would give up.
