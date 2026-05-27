# Erweitert rxchi1d/n8n-ffmpeg um Python + Roborock CLI + bsearch
FROM rxchi1d/n8n-ffmpeg:latest

USER root

# --- Python + Build-Umgebung für cryptography (Alpine) ---
RUN apk update && apk add --no-cache --force-broken-world \
    python3 \
    py3-pip \
    py3-netifaces \
    gcc \
    musl-dev \
    libc-dev \
    linux-headers \
    python3-dev \
    libffi-dev \
    openssl-dev \
    cargo \
    pkgconf \
    nodejs \
    npm

# --- python-miio + yt-dlp ---
RUN pip3 install --no-cache-dir --break-system-packages --upgrade pip setuptools wheel && \
    pip3 install --no-cache-dir --break-system-packages python-miio yt-dlp

# --- bsearch-cli (Brave Search CLI) von GitHub ---
RUN git clone https://github.com/steimbyte/bsearch-cli.git /tmp/bsearch-cli && \
    cd /tmp/bsearch-cli && \
    npm install && \
    cp -r /tmp/bsearch-cli /opt/bsearch-cli && \
    ln -sf /opt/bsearch-cli/index.js /usr/local/bin/bsearch && \
    ln -sf /opt/bsearch-cli/index.js /usr/local/bin/b && \
    chmod +x /opt/bsearch-cli/index.js && \
    rm -rf /tmp/bsearch-cli

# --- Roborock Credentials (set at runtime) ---
ENV ROBOROCK_HOST=""
ENV ROBOROCK_TOKEN=""

# --- Roborock CLI Script ---
COPY roborock_cli.py /usr/local/bin/roborock
RUN chmod +x /usr/local/bin/roborock

USER node
ENV NODES_EXCLUDE="[]"
ENV BRAVE_API_KEY=""
