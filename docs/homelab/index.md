# Homelab

My homelab is where I practice what I'm studying: Linux, networking, detection, and cloud security. This page outlines my current setup and how I've built the lab over time.

!!! note "Sanitized on purpose"
    Addresses, hostnames, and identifiers on this site are placeholders. The design is real; the details are not.

## Goals

- Run everything I study, from Linux and networking through detection engineering and cloud.
- Route all lab traffic through a firewall I configure and can read the logs of.
- Build machines from scripts and code so they can be rebuilt, not hand-tuned.
- Measure what works: test detections and score AI tools against my own verdicts.

## Current architecture - WIP (Begins with Phase 2)

![Homelab architecture - diagram placeholder](../assets/homelab-architecture-v1.png)

*Diagram last updated: TBD. Older versions are in the [change history](#change-history).*

Notes on what to summarize: how traffic gets in, where the firewall sits, what's on each segment, and where logs go.

## Hardware

| Device | Role | Specs | Notes |
|---|---|---|---|
| Laptop | Daily driver and lab host | Ryzen AI 9 HX 370, 32 GB RAM, 2 TB SSD, Fedora | Placeholder for backup information - pending progress from Phase 0 |
| Proxmox host | Virtualization | Add hardware here | Phase 1 |
| Network gear | Switching and routing | Add model(s) here | VLAN support? |

## Build timeline
Each service appears when its roadmap phase starts. Update the status as you go: Planned, In progress, Running, Retired.

| Phase | Service | Purpose | Status | Write-up |
|---|---|---|---|---|
| 0 | Fedora hardening, SSH keys, backups | Safe base machine | In Progress | |
| 1 | Proxmox, one VM, one container | Virtualization basics | Planned | |
| 1 | Navidrome (container) | A real service to run and patch | Planned | |
| 1 | Local LLM (llama.cpp server) | Private AI | Done |[Local AI Workstation](../writeups/0-setup-and-habits/local-ai-workstation.md)|
| 2 | pfSense or OPNsense | All lab traffic routed and logged | Planned | |
| 2 | Wireshark, optional Security Onion or Zeek | See what the network does | Planned | |
| 3 | Active Directory lab (Windows Server and client) | Identity and group policy practice | Planned | |
| 4 | OWASP Juice Shop plus a WAF | Web attacks and defense | Planned | |
| 5 | Wazuh | SIEM and alerting | Planned | |
| 5 | Splunk Free with Boss of the SOC data | Log search practice | Planned | |
| 5 | Sysmon plus Atomic Red Team | Generate and detect real techniques | Planned | |
| 5 | Honeypot (Cowrie) | Real attack traffic into Wazuh | Planned | |
| 6 | AWS account baseline in Terraform | Cloud security as code | Planned | |

## Network plan - WIP

*Draft. Finalize in Phase 2 when VLANs and firewall rules are built, then publish the rules with an explanation of each allow.*

| VLAN | Name | Subnet | Purpose | Internet access |
|---|---|---|---|---|
| 10 | Management | `10.0.10.0/24` | Admin interfaces only | Updates only |
| 20 | Trusted | `10.0.20.0/24` | Personal devices | Yes |
| 30 | Lab | `10.0.30.0/24` | Test VMs and servers | Restricted |
| 40 | Attack | `10.0.40.0/24` | Isolated offensive practice (optional track) | None |

Rule of thumb: default deny between VLANs, with every allow rule documented.

## How the lab itself is secured

- Management interfaces reachable only from the Management VLAN.
- SSH keys only, with password login off.
- Updates on a schedule: weekly for VMs, monthly for network gear.
- Snapshots before big changes, and a tested restore.
- Secrets never committed to Git (pre-commit scanner on).

## Change history

Newest entries first. Lines added whenever the lab changes in a way that matters.

| Date | Change | Why | Link |
|---|---|---|---|
| YYYY-MM-DD | Initial lab design | Starting point | Diagram v1 |

## What's next

- [ ] Phase 1: Proxmox with one VM and one container
- [ ] Phase 2: Route lab traffic through the firewall
- [ ] Publish the network diagram with each firewall rule explained

---

*Last updated: 2026-12-14*
