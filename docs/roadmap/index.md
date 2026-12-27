# Roadmap

A 20-month plan to move into cybersecurity engineering, starting December 2026. I'm aiming at defensive and cloud security, with AI as a core skill that I use, build with, and then secure.

My roadmap centers around projects to apply and continuously practice what I learn. 
I am also pursuing relevant certifications as I master theory and skills along the way. 

The plan has 57 milestones, 31 core projects, and 18 optional ones, about 960 hours in total. This page is the summary. *Every objective, lab, and source is in the full plan: [Cybersecurity engineering roadmap v2 (PDF)](cybersecurity-engineer-roadmap-v2.pdf).*

## Where I am

**Current phase:** Phase 0, Setup and habits, with Phase 1, Linux, started alongside · **Month:** 0 of 20 · **Last updated:** 2026-12-27

**Done so far**

- [Local AI workstation](../writeups/0-setup-and-habits/local-ai-workstation.md): a local model and sandboxed agents, built, tested, and written up.
- Two DeepLearning.AI courses: Generative AI for Everyone and AI Prompting for Everyone.
- port-check, my first small Python tool with tests.
- OverTheWire Bandit levels 0 to 7.

**Next**

- Milestone 0.1: SSH with keys only, and backups I have restored from.
- Milestone 1.1: the command line and filesystem, with Bandit up to level 12.
- On the side: ssh-watch, a Python tool that finds failed logins in SSH logs.

## How the plan works

I work on one milestone at a time. Each one has objectives, a lab, and a test that says when it's finished. If I can already pass the test, I skip the milestone.

I move on from a phase when:

- every milestone in it passes its test
- every core project is finished and published
- I score 80% or more on a closed-book check of the whole phase

The months are a guide for booking exams, based on about 12 hours a week. If a week is smaller, the order stays the same and the dates move.

## Phases

Months are counted from December 2026. Calendar dates are approximate.

| Phase | Months | Hours | Milestones | Status | What I published |
|---|---|---|---|---|---|
| 0 Setup and habits | 0 to 0.5 | 16 | 3 | In progress | [Local AI workstation](../writeups/0-setup-and-habits/local-ai-workstation.md) |
| 1 Linux | 0.5 to 2.5 | 80 | 6 | In progress | |
| 2 Networking and CCNA | 2 to 6.5 | 170 | 8 | Planned | |
| Python and bash (alongside) | 2 to 14 | 60 | 5 | Started early | |
| 3 Security foundations | 6.5 to 8.5 | 80 | 5 | Planned | |
| 4 Web security | 8.5 to 10 | 60 | 5 | Planned | |
| 5 Blue team and detection | 10 to 13.5 | 140 | 7 | Planned | |
| 6 Cloud security engineering | 13.5 to 19 | 190 | 7 | Planned | |
| [AI track](../ai/index.md) (alongside) | 0.5 to 20 | 166 | 9 | In progress | [Local AI workstation](../writeups/0-setup-and-habits/local-ai-workstation.md) |
| Offensive track (optional) | After 14 | | 2 | Optional | |

Status values: Planned, Started early, In progress, Done.
The projects for each phase are on the [Projects](../projects/index.md) page.

## Milestones by phase

Open a phase to see its milestones and the test each one has to pass.

??? note "Phase 0: Setup and habits"

    Set up my tools and the write-up habit first, so nothing I do gets lost.

    | | Milestone | Proven when |
    |---|---|---|
    | 0.1 | A machine I can trust | Files restored from both a snapshot and a backup, and a password login over SSH is refused |
    | 0.2 | Git and a public portfolio | The homelab repo is public, its README renders, and gitleaks runs on every commit |
    | 0.3 | A learning loop that runs itself | One graded closed-book check, with the misses queued for the next one |

??? note "Phase 1: Linux"

    Almost all security work runs on or touches Linux.

    | | Milestone | Proven when |
    |---|---|---|
    | 1.1 | Command line and filesystem | Bandit 0 to 12 done, and I can explain each command I used |
    | 1.2 | Permissions, users, and sudo | A broken permissions setup fixed in 10 minutes, with the cause explained |
    | 1.3 | Processes, services, and packages | My model server starts at login as a systemd service and survives a reboot |
    | 1.4 | Logs and text processing | I find why a service failed, and rank the top failed-login users, using only the terminal |
    | 1.5 | Bash scripting | A 30-line script from a blank file in an hour that passes shellcheck |
    | 1.6 | VMs, containers, and a homelab | A broken VM rolled back to a snapshot, and an isolated VM that can't reach my router |

??? note "Phase 2: Networking and CCNA"

    I can't defend what I can't read. Pass CCNA v2.0, and read a packet capture.

    | | Milestone | Proven when |
    |---|---|---|
    | 2.1 | Models, cabling, and packets | A short capture I didn't record, explained start to finish |
    | 2.2 | IPv4, IPv6, and DHCP | 20 mixed subnetting questions in 20 minutes, 90% right |
    | 2.3 | Switching and VLANs | Three VLANs with trunks and EtherChannel from a blank file in 45 minutes |
    | 2.4 | Routing | Three planted routing faults found and fixed in 30 minutes |
    | 2.5 | Network services and security | Tests show my ACLs block exactly what the policy says and nothing else |
    | 2.6 | Wireless, operations, automation, and AI | Every topic in Cisco's domain 5 explained in two sentences |
    | 2.7 | My own network, watched | Shown an unlabeled capture, I name the scan type and the evidence |
    | 2.8 | CCNA exam readiness | 85% or more on two v2.0 practice exams, then book the real one |

??? note "Python and bash, all along"

    Security engineers automate, and small tools I use myself teach me more than finished courses.

    | | Milestone | Proven when |
    |---|---|---|
    | P.1 | Python basics and tests | A working tool with tests, from a blank file, in two hours without AI |
    | P.2 | Parsing logs and data | A parser for a log format I've never seen, written without AI |
    | P.3 | APIs, networks, and secrets | A tool that survives a wrong key, a timeout, and a rate limit |
    | P.4 | SQL for investigators | Five questions about a new dataset answered in 45 minutes |
    | P.5 | AI-assisted coding I still own | Someone picks any 20 lines of my AI-assisted code and I explain them |

??? note "Phase 3: Security foundations"

    Turn the lab work into the concepts and vocabulary the job uses, then pass Security+.

    | | Milestone | Proven when |
    |---|---|---|
    | 3.1 | Controls, risk, and cryptography | A TLS connection, certificate included, explained on a blank page |
    | 3.2 | Threats, vulnerabilities, and AI risk | Ten short scenarios, with the attack and best control named for nine |
    | 3.3 | Active Directory and identity | The AD lab rebuilt from my own guide in under three hours |
    | 3.4 | Architecture and hardening | Five weaknesses marked on a network diagram, with a fix for each |
    | 3.5 | Operations, governance, and the exam | 85% or more on two practice exams, then book the real one |

??? note "Phase 4: Web security"

    Many breaches start at a web app or API, so I need to know how they break and how to fix them.

    | | Milestone | Proven when |
    |---|---|---|
    | 4.1 | HTTP, sessions, and Burp Suite | A full login explained, request by request, from Burp history |
    | 4.2 | Injection and XSS | Three new labs in each topic without hints |
    | 4.3 | Access control, auth, and server-side flaws | An access control flaw found in Juice Shop without a guide |
    | 4.4 | Defending web apps | My own WAF bypassed once, then that bypass blocked |
    | 4.5 | Attacking and defending LLM web apps | An indirect prompt injection explained to a developer, with the control that limits it |

??? note "Phase 5: Blue team and detection"

    My specialty: investigate alerts, then write the detections behind them.

    | | Milestone | Proven when |
    |---|---|---|
    | 5.1 | How a SOC thinks | Ten alerts triaged with written reasons, at least eight verdicts right |
    | 5.2 | SIEM: Wazuh and Splunk | Ten Boss of the SOC questions answered without a walkthrough |
    | 5.3 | Endpoint evidence: Windows and Linux | The first foothold found in an event log export I didn't make |
    | 5.4 | Network and email evidence | One malware traffic exercise solved, matching the published answer |
    | 5.5 | Detection engineering | Every rule fires on its test and stays quiet over a normal day |
    | 5.6 | Incident response and forensics | One full lab, from alert to report, in a single sitting |
    | 5.7 | AI in the SOC, and the exam | I can show with numbers when my AI triage helps and when it fails |

??? note "Phase 6: Cloud security engineering"

    The engineering part: building secure systems as code.

    | | Milestone | Proven when |
    |---|---|---|
    | 6.1 | AWS core services | A three-tier app drawn from memory, with each choice explained |
    | 6.2 | Identity and access in AWS | The privilege escalation spotted in each of five policies |
    | 6.3 | Logging, detection, and response in AWS | The timeline of my own attack rebuilt from the logs alone |
    | 6.4 | Terraform and secure baselines | Destroy and apply gives me the same secure baseline |
    | 6.5 | Containers and Kubernetes | A bad deployment file hardened, with every change explained |
    | 6.6 | Pipelines and detection as code | The pipeline blocks a public S3 bucket and a fake secret, and lets a good change through |
    | 6.7 | AI workloads and the exam | 80% or more on two practice exams, then book the real one |

??? note "AI track: use it, build with it, secure it"

    Runs alongside every phase, about two hours a week. More on the [AI page](../ai/index.md).

    | | Milestone | Proven when |
    |---|---|---|
    | A1.1 | How LLMs work, and where they fail | Tokens, context, and hallucinations explained to a non-technical friend |
    | A1.2 | Local models and sandboxed agents | My setup drawn from memory, with its trust boundaries |
    | A1.3 | A second brain that compounds | Four of five answers from my notes are right and name their sources |
    | A2.1 | Agents, tools, and MCP | The agent answers a question it could only answer with my tool |
    | A2.2 | Workflows and guardrails | My agent refuses an action it isn't allowed to take |
    | A2.3 | Evaluation | Numbers that prove the AI helps, or that it doesn't |
    | A3.1 | Threat-model an AI system | Each OWASP agentic risk maps to a control, or to a gap I accept |
    | A3.2 | Attack it, fix it, retest it | I break my own agent, fix it, and show the retest |
    | A3.3 | Govern it | A non-technical person can repeat my five-minute AI risk briefing back to me |

??? note "Offensive track (optional)"

    Only after month 14, and only if it pulls me. Knowing attacks makes me a better defender.

    | | Milestone | Proven when |
    |---|---|---|
    | O.1 | Run a basic engagement | Three easy practice boxes without a walkthrough |
    | O.2 | Purple-team my own domain | My detections catch my own attacks |

## Certifications

Each exam closes the phase that taught me most of it.

| Target | Cert | Status |
|---|---|---|
| Month 6.5 (~Jun 2027) | Cisco CCNA 200-301 v2.0 (new version, available from February 3, 2027) | Planned |
| Month 8.5 (~Aug 2027) | CompTIA Security+ SY0-801 | Planned |
| Month 12 (~Dec 2027) | HTB CJCA | Optional |
| Month 13.5 (~Jan 2028) | CyberDefenders CCD L1 | Planned |
| Month 17.5 (~May 2028) | AWS Solutions Architect Associate | Planned |
| After my first security job | AWS Security Specialty SCS-C03 | Later |

Date earned and verification links to be added on completion.

## Checkpoints

- **Month 8.5, start applying:** CCNA, Security+, and at least four published pieces (homelab build log, nmap on the wire, Packet Tracer lab pack, AD lab guide).
- **Month 13.5:** Detection lab with ten tested Sigma rules, three investigation reports, and an AI SOC analyst scored on 50 labeled alerts.
- **Month 19:** AWS landing zone in Terraform, behind a pipeline that blocks insecure changes.
- **Month 20:** Threat model and red-team report on my own AI SOC analyst.

## What I'm doing differently as I learn

A short running list of changes to the plan and why. 

- 2026-12-22: Broke each phase into milestones with a pass or fail test, because the first version was too high-level to tell me what to work on next. I also dropped weekly targets in favor of finishing the next milestone.
- 2026-12-12: Moved CCNA up to Phase 2 and made AI a core track instead of a side one.

---

*Last updated: 2026-12-27*
