# Title of the lab or project

!!! info "At a glance"
    **Roadmap phase:** e.g. Phase 2, Networking and CCNA
    **Ship-it item:** copy the line from your roadmap this satisfies
    **Status:** Planned / In progress / Done · **Dates:** YYYY-MM-DD to YYYY-MM-DD
    **Skills:** e.g. VLANs, OSPF, ACLs, Sigma rules, Terraform
    **Maps to:** exam objective or MITRE ATT&CK ID (for example CCNA 2.x, T1110)
    **Repo:** [github.com/YOUR-USERNAME/repo-name](https://github.com/YOUR-USERNAME/repo-name)

## Objective

One or two sentences. What are you proving or building, and why does it matter for defense?

## Setup

![Diagram of the setup](../assets/project-name-setup.png)

Two or three sentences walking through the diagram. Use placeholder IPs and hostnames only (for example `10.0.20.0/24`, `lab-fw01`).

| Component | Role | Notes |
|---|---|---|
| Example firewall VM | Routes and filters between segments | pfSense, 2 vCPU, 2 GB RAM |
| Example target VM | Machine under test | Fedora Server, lab network only |

## Steps

Numbered, in the order you did them. Keep each short and link to the repo for full configs.

1. What you configured first.
2. What you did next.
3. How you tested it.

```text
# a short, relevant, sanitized snippet. No real IPs, keys, or passwords.
```

## What broke

The section hiring managers read first. Add one block per problem.

- **Symptom:** what you saw.
- **Cause:** what it turned out to be.
- **Fix:** what you changed.
- **How I found it:** commands, logs, or captures (`tcpdump`, `journalctl`, `show` output, firewall logs).

## Why it worked

Explain the mechanism in your own words, as if to a teammate. This is what an interviewer will probe, so write what you'd say out loud.

## How I'd detect it

For an attack or misconfiguration: which log, packet, or alert shows it, and what rule would catch it. For a build: how you'd know it stopped working.

- Log source or telemetry:
- What it looks like:
- Detection idea (Sigma, Wazuh rule, alert threshold):

## Evidence

- Screenshots (crop out anything personal).
- Test output showing it works, and a test showing it fails when it should.
- Repo link, with a tag or commit for the final version.

## AI use

*Delete this section if you didn't use AI.*

- **What the AI wrote or suggested:**
- **What I changed or rejected, and why:**
- **How I checked it was right:**

## Next

- [ ] One improvement
- [ ] One thing to build on, linked to a future project

---

*Last updated: YYYY-MM-DD*
