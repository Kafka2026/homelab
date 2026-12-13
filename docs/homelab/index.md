# Homelab

My homelab is where I practice what I'm studying: Linux, networking, detection, and cloud security. This page shows how it's built today and how it got here.

!!! note "Sanitized on purpose"
    Addresses, hostnames, and identifiers on this site are placeholders. The design is real; the details are not.

## Goals

- Run everything I study, from Linux and networking through detection engineering and cloud.
- Route all lab traffic through a firewall I configure and can read the logs of.
- Build machines from scripts and code so they can be rebuilt, not hand-tuned.
- Measure what works. Detections get tested, and AI tools get scored against my own verdicts.

## Current architecture

![Homelab architecture](../assets/homelab-architecture-v1.png)

*Diagram last updated: YYYY-MM-DD. Older versions are in the [change history](#change-history).*

Three or four sentences: how traffic gets in, where the firewall sits, what's on each segment, and where logs go.

## Hardware

| Device | Role | Specs | Notes |
|---|---|---|---|
| Laptop | Daily driver and lab host | Ryzen AI 9 HX 370, 32 GB RAM, 1 TB SSD, Fedora | Btrfs snapshots (Snapper) plus restic to an external drive |
| Proxmox host | Virtualization | Add your hardware | Phase 1 |
| Network gear | Switching and routing | Add your model | VLAN support? |

## Build timeline

Each service appears when its roadmap phase starts. Update the status as you go: Planned, In progress, Running, Retired.

| Phase | Service | Purpose | Status | Write-up |
|---|---|---|---|---|
| 0 | Fedora hardening, SSH keys, backups | Safe base machine | Planned | |
| 1 | Proxmox, one VM, one container | Virtualization basics | Planned | |
| 1 | Navidrome (container) | A real service to run and patch | Planned | |
| 1 | Local LLM (llama.cpp as a systemd service) | Private AI, runs through reboots | Planned | |
| 2 | pfSense or OPNsense | All lab traffic routed and logged | Planned | |
| 2 | Wireshark, optional Security Onion or Zeek | See what the network does | Planned | |
| 3 | Active Directory lab (Windows Server and client) | Identity and group policy practice | Planned | |
| 4 | OWASP Juice Shop plus a WAF | Web attacks and defense | Planned | |
| 5 | Wazuh | SIEM and alerting | Planned | |
| 5 | Splunk Free with Boss of the SOC data | Log search practice | Planned | |
| 5 | Sysmon plus Atomic Red Team | Generate and detect real techniques | Planned | |
| 5 | Honeypot (Cowrie) | Real attack traffic into Wazuh | Planned | |
| 6 | AWS account baseline in Terraform | Cloud security as code | Planned | |

## Network plan

*Draft. Finalize in Phase 2 when you build VLANs and firewall rules, then publish the rules with an explanation of each allow.*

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

Newest first. Add a line whenever the lab changes in a way that matters.

| Date | Change | Why | Link |
|---|---|---|---|
| YYYY-MM-DD | Initial lab design | Starting point | Diagram v1 |

## What's next

- [ ] Phase 1: Proxmox with one VM and one container
- [ ] Phase 2: Route lab traffic through the firewall
- [ ] Publish the network diagram with each firewall rule explained

---

*Last updated: YYYY-MM-DD*
