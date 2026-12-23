# Hermes Agent dev box: official image + developer tools.
# -desktop variant = same release plus TigerVNC, Xfce and Chromium for Agent Screen
# (the agent's own desktop, viewable/takeover from Hermes Desktop). Nothing starts at boot.
FROM nousresearch/hermes-agent:stable-desktop

USER root
ARG GLAB_VERSION=1.140.0
RUN set -eux; \
    apt-get update; \
    apt-get install -y --no-install-recommends \
      jq sqlite3 tmux htop vim-tiny less rsync unzip zip wget gnupg ca-certificates \
      openssh-client dnsutils iputils-ping postgresql-client; \
    # GitHub CLI
    install -d -m 0755 /etc/apt/keyrings; \
    wget -qO /etc/apt/keyrings/githubcli.gpg https://cli.github.com/packages/githubcli-archive-keyring.gpg; \
    echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/githubcli.gpg] https://cli.github.com/packages stable main" > /etc/apt/sources.list.d/github-cli.list; \
    apt-get update; apt-get install -y --no-install-recommends gh; \
    # GitLab CLI
    arch=$(dpkg --print-architecture); \
    wget -qO /tmp/glab.deb "https://gitlab.com/gitlab-org/cli/-/releases/v${GLAB_VERSION}/downloads/glab_${GLAB_VERSION}_linux_${arch}.deb"; \
    apt-get install -y /tmp/glab.deb; rm /tmp/glab.deb; \
    # uv
    wget -qO- https://astral.sh/uv/install.sh | env UV_INSTALL_DIR=/usr/local/bin UV_NO_MODIFY_PATH=1 sh; \
    rm -rf /var/lib/apt/lists/*

# Python deps of the Honcho memory plugin (the image blocks runtime installs into /opt/hermes).
RUN uv pip install --no-cache --python /opt/hermes/.venv/bin/python 'honcho-ai>=2.5.0,<3'
