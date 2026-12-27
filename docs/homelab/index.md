# Homelab

My homelab is where I practice what I'm studying: Linux, networking, detection, and cloud security. This page outlines my current setup and how I've built the lab over time.

!!! note "Sanitized on purpose"
    Addresses, hostnames, and identifiers on this site are placeholders. The design is real; the details are not.

## Goals

- Run everything I study, from Linux and networking through detection engineering and cloud.
- Route all lab traffic through a firewall I configure and can read the logs of.
- Build machines from scripts and code so they can be rebuilt, not hand-tuned.
- Measure what works: test detections and score AI tools against my own verdicts.

## Current architecture

Today the lab is one laptop. It runs a local AI model and three sandboxed or restricted agent setups. The firewall, segments, and servers below don't exist yet.

![Diagram of the local AI workstation: one model server, two agents in containers, and one restricted agent on the host](../assets/local_ai_workstation_1.png)

- The model server only listens on the laptop itself and needs an API key.
- The agents that can read the web run their commands in rootless Podman containers, and see only the folders I mount.
- The one agent that works on the real system has its web tools turned off.

The [Local AI workstation](../writeups/0-setup-and-habits/local-ai-workstation.md) write-up covers what broke and how I tested the safeguards.

*Diagram last updated: 2026-12-22. Older versions are in the [change history](#change-history).*

### Where it's going

- **Phase 1:** one VM and one container on an isolated network that can't reach my home network, plus the first full lab diagram.
- **Phase 2:** all lab traffic goes through a firewall, split into zones, with a second machine watching for scans.
- **Phase 5:** Linux and Windows logs feed a SIEM, where I write and test detections.
- **Phase 6:** the cloud side is built in AWS from code.

## Hardware

| Device | Role | Specs | Notes |
|---|---|---|---|
| Framework Laptop 13 Pro | Daily driver and lab host | Core Ultra X7 358H, Arc B390 integrated GPU, 32 GB shared RAM, 2 TB SSD, Fedora 45 | Btrfs snapshots and restic backups are in progress (Phase 0) |
| Virtualization host | VMs and containers | To be decided | Phase 1. Proxmox if I get a spare machine, otherwise virt-manager on the laptop |
| Network gear | Switching and routing | To be decided | Phase 2. Needs VLAN support |

## Build timeline

Each service appears when its roadmap phase starts. Status values: Planned, In progress, Running, Retired. Items marked optional are extras I'll add if time allows.

| Phase | Service | Purpose | Status | Write-up |
|---|---|---|---|---|
| 0 | Fedora hardening, SSH keys, backups | Safe base machine with tested restores | In progress | |
| 0 | Local AI workstation (llama.cpp, Hermes, OpenCode) | Private AI with sandboxed agents | Running | [Local AI workstation](../writeups/0-setup-and-habits/local-ai-workstation.md) |
| 1 | Model server as a systemd service | Starts at login, survives a reboot, logs to the journal | Planned | |
| 1 | restic backup job on a systemd timer | Backups that run themselves and report failures | Planned | |
| 1 | Isolated VM (Proxmox or virt-manager) | A safe place to break things and roll back | Planned | |
| 1 | Navidrome (rootless container) | A real service to run and patch | Planned | |
| 2 | OPNsense or pfSense | All lab traffic routed, segmented, and logged | Planned | |
| 2 | Wireshark and Zeek | See scans and normal traffic the way a defender does | Planned | |
| 2 | Ansible config backups (optional) | Network configs in Git, with changes shown | Planned | |
| 3 | Active Directory lab (Windows Server and one client) | Identity, Group Policy, and least privilege | Planned | |
| 3 | Greenbone or Nessus Essentials | Scan the lab, fix the top findings, scan again | Planned | |
| 3 | Small certificate authority (optional) | Issue, trust, and revoke certificates | Planned | |
| 4 | OWASP Juice Shop behind a WAF (OWASP Core Rule Set) | Web attacks, and what a WAF does and doesn't stop | Planned | |
| 5 | Wazuh | SIEM and alerting for Linux and Windows logs | Planned | |
| 5 | Splunk Free with Boss of the SOC data | Log search practice | Planned | |
| 5 | Windows VM with Sysmon and Atomic Red Team | Run known techniques and detect them with my own Sigma rules | Planned | |
| 5 | AI SOC analyst | Suggests alert verdicts, scored against mine on 50 alerts | Planned | |
| 5 | Honeypot (Cowrie, optional) | Real attack traffic, on a disposable cloud server kept separate from home | Planned | |
| 6 | AWS landing zone in Terraform | Logging, detection, least-privilege IAM, and budgets as code | Planned | |
| 6 | CI/CD pipeline with security gates | Blocks insecure changes, and ships tested detections | Planned | |
| 6 | Local Kubernetes cluster (Kubernetes Goat) | Break and harden a cluster | Planned | |

## Network plan - WIP

*Draft. None of this is built yet. I'll finalize it in Phase 2 with the firewall, then publish the rule table with a reason for every rule and tests of both allowed and blocked paths.*

| VLAN | Name | Subnet | Purpose | Internet access |
|---|---|---|---|---|
| 10 | Management | `10.0.10.0/24` | Admin interfaces only | Updates only |
| 20 | Trusted | `10.0.20.0/24` | Personal devices | Yes |
| 30 | Lab | `10.0.30.0/24` | Test VMs and servers | Restricted |
| 40 | Attack | `10.0.40.0/24` | Isolated attack practice: scans, ARP spoofing, and vulnerable apps | None |

Rule of thumb: default deny between VLANs, with every allow rule documented.

## How the lab itself is secured

**In place**

- The model server listens on `127.0.0.1` only and requires an API key.
- Agents that read the web run their commands in rootless containers, with SELinux enforcing and only chosen folders mounted.
- Notes and projects are under Git, so bad edits can be undone.
- A pre-commit scanner checks this repo for secrets.

**Planned**

- Phase 0: SSH keys only, with password login off.
- Phase 0: snapshots before big changes, and a tested restore.
- Phase 1: an isolated lab network, proven by a test that it can't reach home.
- Phase 2: management interfaces reachable only from the Management VLAN.
- Phase 2: default deny between segments.
- As machines are added: updates on a schedule, weekly for VMs and monthly for network gear.

## Change history

Newest entries first. Lines added whenever the lab changes in a way that matters.

| Date | Change | Why | Link |
|---|---|---|---|
| 2026-12-20 | Local AI workstation running | Private AI for study, with limits on what agents can reach | [Write-up](../writeups/0-setup-and-habits/local-ai-workstation.md) |
| 2026-12-14 | Initial lab design | Starting point | This page |

## What's next

- [ ] Phase 0: Turn off SSH password login, and restore a file from both a snapshot and a restic backup
- [ ] Phase 1: Run the model server and the backup job as systemd services
- [ ] Phase 1: One VM and one container on an isolated network, with a diagram
- [ ] Phase 2: Route lab traffic through the firewall
- [ ] Phase 2: Publish the network diagram with each firewall rule explained

---

*Last updated: 2026-12-27*
