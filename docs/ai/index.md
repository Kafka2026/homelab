# AI for security

AI runs through my whole roadmap in three stages: first I use it, then I build with it, then I secure it. 
Everything I publish here is something I tried, measured, or broke.

## Where I am

**Current stage:** 1, Use it · **Last updated:** 2026-12-27

| Stage | Months | Status | What I published |
|---|---|---|---|
| 1. Use it | 0.5 to 6.5 | In progress | [Local AI workstation](../writeups/0-setup-and-habits/local-ai-workstation.md) |
| 2. Build with it | 6.5 to 13.5 | Planned | |
| 3. Secure it | 13.5 to 20 | Planned | |

## Stage 1: Use it

What I can do by the end: explain how LLMs work and why they hallucinate, write prompts whose answers I can check, run and defend a local setup, and get sourced answers from my own notes.

**Done**

- [Local AI workstation](../writeups/0-setup-and-habits/local-ai-workstation.md): a 35B mixture-of-experts model on an integrated GPU, with sandboxed agents and a test for each main safeguard.
- DeepLearning.AI courses: Generative AI for Everyone and AI Prompting for Everyone.

**Next**

- My LLM wiki in Obsidian, with an honest test of how often its answers are right.
- Optional: a benchmark of two or three local models on my own tasks.

## Stage 2: Build with it

What I can do by the end: build agents that do real security work, and measure whether they help. Runs through Phases 3 to 5.

- An MCP server that gives an agent one read-only tool for my SIEM.
- A phishing triage workflow where a person approves the last step.
- An AI SOC analyst, scored against my own verdicts on 50 labeled alerts.

## Stage 3: Secure it

What I can do by the end: threat-model an AI system, attack it, fix it, and brief a manager on the risk. Runs alongside Phase 6.

- A threat model and red-team report on my own AI SOC analyst: 50 attack attempts before and after the fixes.
- Optional: a one-page AI use policy and a five-minute risk briefing.

## How I use AI while learning

- **Studying:** a local agent researches topics and helps organize my notes. It can only change my notes and projects.
- **Coding:** a second agent works in its own container on one project at a time, and asks before it runs shell commands.
- **Troubleshooting:** a third setup helps me fix my own system, with its web tools turned off.
- **Planning and writing:** Claude helps me research options, plan, and tighten write-ups.
- **Checking:** I run the steps myself and test the results. Each write-up says what AI did and how I checked it.

---

*Last updated: 2026-12-27*
