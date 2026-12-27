# Projects

Every phase of my [roadmap](../roadmap/index.md) ends with something I built. Core projects prove the phase, and I plan to finish all of them. Optional ones go deeper on a topic I like. I keep two at most on the go.

Status values: Planned, Up next, In progress, Done.

## Now

| Project | What it is | Status | Link |
|---|---|---|---|
| Local AI workstation | A local model and sandboxed agents, with a reason for each safeguard | Done | [Write-up](../writeups/0-setup-and-habits/local-ai-workstation.md) |
| port-check | A small Python tool with tests | Done | |
| Fedora hardening and backups | Key-only SSH, snapshots, and tested restores, with before and after evidence | In progress | |
| ssh-watch | Reads SSH logs and reports brute-force attempts by IP and user | Up next | |

## Phase 1: Linux

| Project | What it is | Status |
|---|---|---|
| Model server as a systemd service | Starts at login, logs to the journal, and survives a reboot | Planned |
| Backup job on a timer | A bash script that runs restic, checks the result, and reports failures | Planned |
| User and permission audit | A script that lists sudo users, setuid files, world-writable files, and accounts with no password | Planned |
| Homelab build log | My lab with a diagram: host, VMs, containers, and networks | Planned |

*Optional: lessons from Bandit 0 to 20 (no spoilers), break and fix a Linux box.*

## Phase 2: Networking and CCNA

| Project | What it is | Status |
|---|---|---|
| Packet Tracer lab pack | Ten labs with solution notes, three of them troubleshooting | Planned |
| Nmap scans as seen on the wire | Five scan types, the packets they send, and how a defender spots each | Planned |
| Segmented homelab network | A firewall, zones, and a rule table with a reason for every rule | Planned |
| Small office from a written spec | 60 staff, three VLANs, OSPF, NAT, ACLs, and DHCP from a blank file | Planned |

*Optional: Zeek network monitor, network config backup with Ansible.*

## Python and bash, all along

| Project | What it is | Status |
|---|---|---|
| ssh-watch | Failed login detector for SSH logs | Up next |
| IOC lookup tool | Checks an IP, domain, or hash against two sources | Planned |
| File integrity monitor | Reports what was added, changed, or removed in a folder | Planned |

*Optional: port-check (done), auth log database in SQLite, threaded port scanner, 2FA code generator.*

## Phase 3: Security foundations

| Project | What it is | Status |
|---|---|---|
| Active Directory lab build | A domain controller, a client, and Group Policy, with a guide someone else could follow | Planned |
| Hardening with before and after evidence | One Linux and one Windows host, with scan results for both | Planned |
| Incident report | A weakness I plant, exploit, detect, fix, and report on one page | Planned |

*Optional: small certificate authority, phishing email teardown.*

## Phase 4: Web security

| Project | What it is | Status |
|---|---|---|
| Juice Shop: ten findings | Written like a real report, with attack, evidence, impact, and fix | Planned |
| WAF in front of Juice Shop | The OWASP Core Rule Set, one false positive tuned, and one bypass closed | Planned |
| Fix a vulnerable app | Three bugs fixed in code, with a test for each | Planned |

*Optional: prompt injection versus SQL injection.*

## Phase 5: Blue team and detection

| Project | What it is | Status |
|---|---|---|
| Detection lab: ten Sigma rules | Mapped to MITRE ATT&CK, each with the test that fires it | Planned |
| Three investigation reports | One endpoint, one network, and one phishing case | Planned |
| AI SOC analyst | Suggests alert verdicts, scored on 50 labeled alerts | Planned |

*Optional: SSH honeypot and dashboard, one threat hunt.*

## Phase 6: Cloud security engineering

| Project | What it is | Status |
|---|---|---|
| Secure AWS landing zone | Logging, detection, least-privilege IAM, and budgets in Terraform | Planned |
| Pipeline with security gates | Code, dependency, secret, and infrastructure scans on every push | Planned |
| Detection as code | Sigma and AWS rules, tested and shipped by the pipeline | Planned |
| flAWS: the control that would have stopped it | Each level explained from the defender's side | Planned |

*Optional: three-tier app on AWS, AI SOC analyst on AWS, leaked key response runbook.*

## AI track

| Project | What it is | Status |
|---|---|---|
| My LLM wiki, and what it gets wrong | How my notes answer questions, with an accuracy number | Planned |
| MCP server for my SIEM | One read-only tool that lets an agent query my logs | Planned |
| Phishing triage workflow | Email in, verdict and ticket out, with a person approving the last step | Planned |
| Threat model and red-team report | Attacks on my own AI SOC analyst, the fixes, and the retest | Planned |

*Optional: local model benchmark, AI risk briefing and policy.*

## Offensive track (optional)

| Project | What it is | Status |
|---|---|---|
| Purple-team write-up | Three attacks on my own lab, the logs they left, and the rules that caught them | Planned |

---

*Last updated: 2026-12-27*
