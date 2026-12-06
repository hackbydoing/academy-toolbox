# Academy Toolbox — Hackbydoing
# Pinned Microsoft base image (same pin as every Hackbydoing lab).
# The toolkit below is apt packages ONLY: signed Ubuntu packages from the
# distro archives. No third-party repos, no downloaded install scripts,
# nothing piped into a shell.
FROM mcr.microsoft.com/devcontainers/base:1-ubuntu-24.04

RUN apt-get update && apt-get install -y --no-install-recommends \
      nmap \
      netcat-openbsd \
      tcpdump \
      tshark \
      john \
      hydra \
      sqlmap \
      nikto \
      dnsutils \
      whois \
      jq \
      tmux \
      python3 \
      python3-pip \
      iproute2 \
      iputils-ping \
      traceroute \
      net-tools \
      openssl \
      binutils \
      file \
      libimage-exiftool-perl \
      curl \
      wget \
      unzip \
      git \
    && rm -rf /var/lib/apt/lists/*
