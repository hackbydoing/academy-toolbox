# 🧰 The Academy Toolbox

**A Hackbydoing lab environment — every path, every room**

Hey, Vex here — your cyber teacher. Every Hackbydoing lesson that says
"open a terminal" means *this* terminal. The Toolbox is a full Linux
machine with the whole toolkit already installed, running in your
browser. No installs, no setup fights, no "it doesn't work on my
computer." You bring the curiosity; the box brings the tools.

## Start the Toolbox

Click **Code → Codespaces → Create codespace** on this repo. The first
start takes a few minutes — GitHub is building your machine and
installing every tool below. After that it opens in seconds. A
terminal is waiting at **Terminal → New Terminal**.

First thing, run the smoke check and watch every tool report in:

```
bash toolbox-check.sh
```

You should see **TOOLBOX READY: 26/26 tools working**. If a lesson
ever feels broken, run that first — it tells you whether the machine
or the command is the problem.

## What's in the box

Plain words first, then the real name — same as every Hackbydoing room.

| Tool | Its job, in plain words | First command to try | Pairs with |
|---|---|---|---|
| `nmap` | See what machines and doors (ports) are awake on a network | `nmap localhost` | Zero to Cyber |
| `nc` (netcat) | Knock on one door and talk to whatever answers | `nc -v localhost 22` | Tools |
| `tcpdump` | Record network traffic to a file for later study | `sudo tcpdump -i lo -c 5` | Cert Prep |
| `tshark` | Read captured traffic like a log book | `tshark --version` | Cert Prep |
| `john` | Crack password hashes — practice ones, in the playground | see `playground/` | Tools |
| `hydra` | Try many logins against a service — lab targets only, always | `hydra -h` | Tools |
| `sqlmap` | Automatically test a web app for SQL injection holes | `sqlmap --version` | Bug Bounty |
| `nikto` | Scan a web server for known misconfigurations | `nikto -Version` | Bug Bounty |
| `dig` | Ask the internet's phone book (DNS) a question | `dig example.com` | Cert Prep |
| `whois` | Find out who registered a domain | `whois example.com` | Cert Prep |
| `jq` | Slice and search JSON data without tears | `jq --version` | Python |
| `tmux` | Many terminal panes in one screen, sessions that survive | `tmux` | Zero to Cyber |
| `python3` | Build your own tools — the hacker's workshop | `python3` | Python |
| `pip3` | Install Python libraries other people built | `pip3 --version` | Python |
| `ip` | See this machine's network addresses and routes | `ip a` | Zero to Cyber |
| `ping` | Ask "are you alive?" across a network | `ping -c 3 localhost` | Zero to Cyber |
| `traceroute` | Map the hops a packet takes to its destination | `traceroute --version` | Cert Prep |
| `ss` / `netstat` | List what this machine is listening on right now | `ss -tlnp` | Zero to Cyber |
| `openssl` | The cryptography Swiss Army knife | `openssl version` | Cert Prep |
| `strings` | Pull readable text out of any file | `strings --version` | Tools |
| `file` | Identify what a file really is, whatever its name claims | `file playground/field-notes.txt` | Zero to Cyber |
| `exiftool` | Read the hidden metadata inside files and photos | `exiftool playground/field-notes.txt` | Tools |
| `curl` | Talk to web servers by hand, see the raw conversation | `curl -I https://example.com` | Bug Bounty |
| `wget` | Download files from the terminal | `wget --version` | Zero to Cyber |
| `unzip` | Open zip archives | `unzip -v` | Zero to Cyber |
| `git` | Save your work with history, share it with the world | `git --version` | Python |

## Practice material, included

- **`playground/`** — four starter exercises that run fully offline:
  crack three practice hashes, catch a brute-force attack hiding in a
  web log, scan your own machine, and interrogate a file's metadata.
  Start there if you're new.
- **`wordlists/common-200.txt`** — the 200 most common passwords on
  Earth, included so you can watch them fail. Read its README before
  you judge it — the list is the lesson.

## The rules

This box is **your own private machine** — a throwaway computer GitHub
lends you, in your browser, under your account. Point these tools at
your own machine, at the playground, and at the lab targets your
lessons name. Never at anyone else's systems, accounts, or networks.

That is not fine print. That is the whole difference between a hacker
and a criminal, and it is how every ethical hacker practices: full
skill, legal targets.

*Open the box. Run the check. Then go do the lesson that sent you here.*
