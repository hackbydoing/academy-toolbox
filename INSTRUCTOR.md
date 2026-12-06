# Instructor notes — Academy Toolbox

**Maps to:** Hackbydoing, ALL paths — this is the shared environment
every room that needs a terminal points at.
**Paths served:** Zero to Cyber (nmap, tmux, ip, file), Cert Prep
(tcpdump, tshark, dig, whois, openssl, traceroute), Bug Bounty
(sqlmap, nikto, curl), Python (python3, pip3, jq, git), Tools courses
(john, hydra, nc, strings, exiftool).

## How it works

- `.devcontainer/devcontainer.json` builds `.devcontainer/Dockerfile`
  (pinned Microsoft base image, below) instead of pulling a prebuilt
  image, and runs `toolbox-check.sh` once when the codespace is
  created, followed by a welcome line.
- The Dockerfile apt-installs the 26-package teaching toolkit and
  cleans the apt lists in the same layer.
- `toolbox-check.sh` probes 26 tools (version/help output, ✓/✗ each)
  and prints a final `TOOLBOX READY: n/n tools working` line. It exits
  non-zero if a core tool (nmap, john, python3) is missing.
- `playground/` is fully offline practice: 3 MD5 hashes of passwords
  that are in `wordlists/common-200.txt` (exactly 200 entries), a
  403-line web log with a 57-line brute-force burst from one
  documentation-range address, and a text file for the exiftool
  exercise. All IPs are RFC 5737 documentation ranges; all people are
  fictional.
- **Honest timing note:** first creation takes a few minutes — the
  image build installs the full toolkit at creation time. Later
  starts are fast. Tell students to launch the Toolbox *before* the
  lesson, not during it.

## Verifying a student's environment

Ask for the output of `bash toolbox-check.sh`. A healthy box ends
with `TOOLBOX READY: 26/26 tools working`. Anything less names the
missing tool on its own ✗ line. A student who cannot produce this
output does not have a working Toolbox yet — fix that before
debugging their lesson commands.

## Security design (why it's built this way)

1. **Pinned base image.** The Dockerfile starts `FROM
   mcr.microsoft.com/devcontainers/base:1-ubuntu-24.04` — the same
   version pin as every Hackbydoing lab, from Microsoft's official
   registry.
2. **Signed distro packages only.** Every tool is an Ubuntu 24.04 apt
   package, signature-checked by apt from the distro archives. There
   are **no** third-party repositories, **no** `curl | bash` installs,
   and **no** unpinned downloads anywhere in the build. (All 26
   package names were verified against the noble package indexes at
   build time.)
3. **No secrets, ever.** The Toolbox needs no tokens, keys, or
   credentials. Never add any to this repo.
4. **No network services.** The container starts nothing that listens.
   No ports are forwarded in the devcontainer config; tools that can
   scan or capture only run when the student runs them, inside their
   own sandbox.
5. **Contained by design.** All activity happens inside the student's
   own Codespace, under their own GitHub account. The playground's
   targets are the sandbox itself and files in the repo — nothing
   shared, nothing external.
6. **Practice data is synthetic.** The wordlist is 200 passwords that
   have been public knowledge for years (its README says plainly what
   it is and is not); the hashes are of three of those passwords,
   under fictional usernames; the log was generated for this repo.
7. **Minimal surface.** No VS Code extensions, no devcontainer
   features, no privileged settings, no Docker-in-Docker.

## Publishing checklist

- [ ] Repo created under the hackbydoing account, public
- [ ] First build timed and verified with a fresh account
      (expect a few minutes; confirm the smoke check prints 26/26)
- [ ] `john` playground exercise run end-to-end in the built image
- [ ] Linked from the Hackbydoing dashboard as the standard
      "Open the Toolbox" environment for terminal rooms
