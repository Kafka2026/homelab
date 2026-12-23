# Local AI workstation

*0 Setup and habits · updated 2026-12-22*

!!! info "At a glance"
    **Roadmap phase:** 0 Setup and habits
    **Ship-it item:** Write up the setup I built: llama.cpp, sandboxed agents, and why each safeguard exists.
    **Status:** Complete · **Dates:** 2026-12-18 to 2026-12-20
    **Skills:** Linux administration, Podman, SELinux, least privilege, secrets handling, performance tuning
    **Maps to:** 0.3 A learning loop that runs itself, A1.2 Local models and sandboxed agents
    **Repo:** **[CONFIRM: repo link, or delete this line]**

## Objective

Run a local AI model and two AI agents on my own laptop to support my learning goals:
- Perform AI agentic workflows with relevant security considerations
- Perform system troubleshooting
- Help me to organize, manage, and practice against my learning roadmap in a structured Obsidian environment

I don't want to give the AI model and agents free reign over my entire file system and I would like to implement safeguards to keep my files secure.

## Setup

![Diagram of the setup](../assets/local-ai-workstation-1.png)

One model server runs on the laptop's GPU and serves three agent setups:
1. **Hermes (`default` profile)** reads the web, but its commands run in a container that sees only my notes and projects. 
2. **OpenCode** runs in its own container and sees one coding project at a time. 
3. **Hermes  (`host`profile)** works on the local file system with command restrictions and its web tools turned off.

| Component                 | Role                   | Notes                                                                    |
| ------------------------- | ---------------------- | ------------------------------------------------------------------------ |
| Framework Laptop 13 Pro   | Hardware               | Core Ultra X7 358H, Arc B390 integrated GPU, 32 GB shared RAM, Fedora 45 |
| llama.cpp                 | Runs the model         | Built from source with Vulkan                                            |
| Qwen3.6-35B-A3B           | The model              | `UD-IQ4_XS` build, about 18 GB, 64K context                              |
| Hermes, `default` profile | Research and study     | Web tools on, commands run in a container                                |
| Hermes, `host` profile    | System troubleshooting | Runs on the real system, web tools off                                   |
| OpenCode 2                | Coding                 | Own container, asks before shell commands                                |
| Podman                    | Runs the containers    | Rootless, with SELinux enforcing                                         |

Safeguards implemented:

| Safeguard                                               | Threat it addresses                                                                         |
| ------------------------------------------------------- | ------------------------------------------------------------------------------------------- |
| Server listens on `127.0.0.1` only                      | Other devices on the network are blocked from using the model                               |
| API key on the server                                   | A web page in my browser sending requests to the local model                                |
| Agent commands run in rootless containers               | A manipulated or mistaken agent reading or changing unexpected files on my system           |
| Only chosen folders are mounted                         | SSH keys, browser data and configs being exposed to an agent                                |
| Separate `host` profile without web tools               | Hidden or unverified instructions in a web page reaching an agent that can change my system |
| No environment variables passed to the Hermes container | Secrets leaking into the sandbox                                                            |
| Installers downloaded and read before running           | Look-alike or tampered install scripts                                                      |
| Notes and projects under git                            | Bad edits I need to undo                                                                    |

## Steps

1. **Cleared the old setup.** My first attempt, with Unsloth and dense 9B and 27B models was too slow to use. I removed it all, including a leftover `llama-cpp` package and the AMD libraries it had pulled in.
2. **Built llama.cpp with Vulkan**. I ensured that it detected the Arc GPU.
3. **Chose and tuned the model.** I benchmarked it with `llama-bench`, then watched memory with `free -h` while using the laptop normally.
4. **Locked down the llama.cpp server.** I bound it to `127.0.0.1` and added an API key, stored in a file only my user can read.
5. **Sandboxed Hermes.** I pointed its command runner at a Podman container, mounted two folders, and created the `host` profile.
6. **Built a container image for OpenCode**.  This includes a launcher that only starts inside my projects folder.
7. **Tested build safeguards.** I asked the agents to do things they shouldn't be able to do.

The core of the OpenCode launcher:

```bash
case "$PWD" in
  "$HOME"/projects/?*) ;;
  *) echo "Run this from inside a folder under ~/projects"; exit 1 ;;
esac
exec podman run --rm -it \
  --network=host \
  --env LLAMACPP_API_KEY \
  -v "$PWD":/work:z \
  -v opencode-data:/root/.local/share/opencode \
  localhost/opencode-box "$@"
```

`--network=host` lets the container reach the model on `127.0.0.1`. ; this container isolates files, not the network.

## What broke

**The "no web" agent reached the web**

- **Symptom:** I asked the `host` profile to search the web, expecting it to fail. It ran `curl` to access web  search without asking me.
- **Cause:** Turning off web tools doesn't remove the shell. Hermes only asks about commands that match its list of dangerous patterns, and plain `curl` wasn't listed.
- **Fix:** I turned off every tool the profile didn't need, including desktop control, set approvals to manual, and added deny rules for `curl`, `wget` and URLs.
- **How I found it:** I tested the boundary, then checked `/tools list` and the commands it had run.

**The model fit, but the laptop ran out of memory**

- **Symptom:** Swap was full and under 1 GiB of RAM was available with a browser open.
- **Cause:** The GPU shares system RAM, and the first model build took about 21 GiB of it.
- **Fix:** A smaller build of the same model and smaller prompt batches. That left about 5.6 GiB available during a long prompt.
- **How I found it:** `free -h` before, during and after running prompts.

**The Hermes sandbox wouldn't start**

- **Symptom:** Podman exit status 125 on every command.
- **Cause:** Hermes asked for its image by a short name. Podman needed to ask which registry to use, and there was no terminal to ask in.
- **Fix:** I pulled the image and configured it by its full name, starting with `docker.io/`.
- **How I found it:** The Hermes logs showed each attempt failing in under a second, before any download began.

**The sandbox started but couldn't read its own home folder**

- **Symptom:** `Permission denied` on `ls ~` inside the container.
- **Cause:** The shared folders still had the SELinux label for home files, which containers aren't allowed to read.
- **Fix:** I labelled only the relevant impacted folders `container_file_t` and made that permanent with `semanage fcontext` and `restorecon`. SELinux stayed on.
- **How I found it:** `ls -Z` shows the label on each folder.

## Why it works

**Performance.**
Dense models use all of their parameters for every token they write. The model I chose is a MoE (mixture-of-experts) model: it has 35 billion parameters but uses about 3 billion per token, so the integrated GPU on my system can handle the bandwidth. 

**Safety.**
Prompt injection opens up an attack surface when an agent can read untrusted content while also having access to files and folders that are worth attacking. I split those jobs. The agent that reads the web can only change my research notes and learning projects. The agent that can change my system isn't given web content.
	
OpenCode's [security policy](https://github.com/sst/opencode/blob/dev/SECURITY.md) says its permission system isn't designed to provide isolation and recommends a container or VM. The container is what limits the damage and adds an extra layer of protection beyond relying on approval prompts.

**What it doesn't cover:**

- The deny rules on the `host` profile aren't a guarante: running unverified code could still get around them.
- The OpenCode container shares the laptop's network.
- Negligence with storing secrets and sensitive information. Agents can read any provided keys and information in the folders I'be mounted.

## Detecting vulnerabilities

These checks indicate that safeguards have slipped or the build needs patching:

| Check | Healthy | Problem |
|---|---|---|
| `ss -tlnp` | Model server on `127.0.0.1:8080` | Local address is `0.0.0.0` or `*` |
| Request to `/v1/models` without the key | `401` | `200` |
| Ask sandboxed Hermes for `/etc/os-release` | Debian | Fedora, so commands are running on the laptop |
| Ask the `host` profile to run `curl` | Refused | It runs |
| `sudo ausearch -m avc -ts recent` | No container denials | A container tried to reach something its label doesn't allow |
| `free -h` | Over 3 GiB available, swap steady | Swap keeps growing |

**Detection idea:** create an alert when port 8080 listens on anything other than `127.0.0.1`, or when `curl` or `wget` starts as a child of the `host` agent.

## Evidence

**Performance benchmarks** (`llama-bench`, first model build, `UD-Q4_K_M`):

| Test              | Result        | [Published result, same chip](https://grigio.org/how-i-got-2-2x-more-tokens-per-second-from-llama-cpp-on-intel-arc/) |
| ----------------- | ------------- | -------------------------------------------------------------------------------------------------------------------- |
| Reading a prompt  | 911 tokens/s  | 686 tokens/s                                                                                                         |
| Writing an answer | 27.4 tokens/s | 32.5 tokens/s                                                                                                        |

I later switched to a smaller model (`UD-Q4_K_XS)` to save memory with similar read speeds and write speeds closer to  35 tokens/s.

**Sandbox check:** Hermes reported Debian 13, an empty home folder, and only `projects/` and `vault/` in its workspace.

![Hermes sandbox check](../assets/local-ai-workstation-2.png)

**Failing safely:** when the container couldn't start, Hermes ran nothing. It didn't fall back to the real system.

**API key check:** `401` without the key, `200` with it. 

![API key check](../assets/local-ai-workstation-3.png)

**`host` profile check:** `curl -I https://example.com` is refused. 

![Blocked curl on the host profile](../assets/local-ai-workstation-4.png)

## AI use

- **What the AI wrote or suggested:** Claude researched build options and outlined the setup guide, scripts and configs, and helped diagnose errors from the output I pasted in. It also polished up this write-up for brevity .
- **How I checked it was right:** I ran every step myself and tested the results. That's how I found that the `host` profile could still reach the web and other initial build steps that needed extra steps to secure.

## Next

- Build out the LLM wiki in Obsidian to organize and document my efforts with the broader learning roadmap 
- Give the OpenCode container its own network, with access only to the model server

---

*Last updated: 2026-12-22*
