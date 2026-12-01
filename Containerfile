# Neli's coworker computer: Debian with the tools a coworker uses.
# Built for linux/arm64 and shipped as an OCI layout; the VM never pulls it.
FROM docker.io/library/node:22-bookworm-slim AS node
FROM docker.io/library/debian:bookworm-slim
RUN apt-get update \
 && apt-get install -y --no-install-recommends \
      ca-certificates curl git chromium fonts-liberation libnss3-tools \
      python3 python3-pip python3-venv sqlite3 \
 && rm -rf /var/lib/apt/lists/*
COPY --from=node /usr/local/bin/node /usr/local/bin/node
COPY --from=node /usr/local/lib/node_modules /usr/local/lib/node_modules
RUN ln -s ../lib/node_modules/npm/bin/npm-cli.js /usr/local/bin/npm \
 && ln -s ../lib/node_modules/npm/bin/npx-cli.js /usr/local/bin/npx \
 && node --version && chromium --version && certutil -H >/dev/null 2>&1; true
