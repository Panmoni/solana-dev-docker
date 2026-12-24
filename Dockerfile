FROM ubuntu:26.04@sha256:a8417def3fc37c2d8cf513fe69ef871d415a45a27847779fae461c5047710edd

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && \
    apt-get install -y --no-install-recommends \
      ca-certificates \
      curl \
      git \
      build-essential \
      pkg-config \
      libssl-dev \
      sudo \
      tini && \
    rm -rf /var/lib/apt/lists/*

RUN useradd -m -s /bin/bash solana && \
    echo 'solana ALL=(ALL) NOPASSWD:ALL' >> /etc/sudoers && \
    chown -R solana:solana /home/solana && \
    echo '' >> /home/solana/.bashrc && \
    echo '# Add Solana CLI to PATH if installed' >> /home/solana/.bashrc && \
    echo 'if [ -d "$HOME/.local/share/solana/install/active_release/bin" ]; then' >> /home/solana/.bashrc && \
    echo '    export PATH="$HOME/.local/share/solana/install/active_release/bin:$PATH"' >> /home/solana/.bashrc && \
    echo 'fi' >> /home/solana/.bashrc

WORKDIR /home/solana
USER solana

ENTRYPOINT ["/usr/bin/tini", "--"]
CMD ["sleep", "infinity"]

