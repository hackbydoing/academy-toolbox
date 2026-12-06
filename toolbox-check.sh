#!/usr/bin/env bash
# Academy Toolbox — smoke check.
# Probes every tool in the box and reports ✓/✗ per tool.
# Exits non-zero if a CORE tool (nmap, john, python3) is missing.
set -u

ok=0
total=0
core_missing=0

check() {
  local name="$1" bin="$2" probe="$3" core="${4:-}"
  total=$((total + 1))
  if command -v "$bin" >/dev/null 2>&1; then
    local ver
    ver="$(eval "$probe" 2>&1 | head -n 1)"
    printf '✓ %-11s %s\n' "$name" "$ver"
    ok=$((ok + 1))
  else
    printf '✗ %-11s MISSING\n' "$name"
    if [ "$core" = "core" ]; then
      core_missing=1
    fi
  fi
}

echo "🧰 Academy Toolbox — checking your tools…"
echo

check nmap       nmap       "nmap --version"        core
check netcat     nc         "nc -h"
check tcpdump    tcpdump    "tcpdump --version"
check tshark     tshark     "tshark --version"
check john       john       "john --help"           core
check hydra      hydra      "hydra -h"
check sqlmap     sqlmap     "sqlmap --version"
check nikto      nikto      "nikto -Version"
check dig        dig        "dig -v"
check whois      whois      "whois --version"
check jq         jq         "jq --version"
check tmux       tmux       "tmux -V"
check python3    python3    "python3 --version"     core
check pip3       pip3       "pip3 --version"
check ip         ip         "ip -V"
check ping       ping       "ping -V"
check traceroute traceroute "traceroute --version"
check netstat    netstat    "netstat --version"
check openssl    openssl    "openssl version"
check strings    strings    "strings --version"
check file       file       "file --version"
check exiftool   exiftool   "exiftool -ver"
check curl       curl       "curl --version"
check wget       wget       "wget --version"
check unzip      unzip      "unzip -v"
check git        git        "git --version"

echo
if [ "$ok" -eq "$total" ]; then
  echo "TOOLBOX READY: $ok/$total tools working"
else
  echo "TOOLBOX NOT READY: $ok/$total tools working — some tools are missing"
fi

if [ "$core_missing" -ne 0 ]; then
  echo "A core tool (nmap, john, or python3) is missing — this box is not usable yet."
  exit 1
fi
exit 0
