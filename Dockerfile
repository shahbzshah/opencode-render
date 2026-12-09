FROM ghcr.io/anomalyco/opencode:2.4.6
# Tools the agent needs to work on The-Tool: git, node/npm, python, bash
RUN apk add --no-cache git nodejs npm python3 bash curl
COPY start.sh /usr/local/bin/start.sh
RUN chmod +x /usr/local/bin/start.sh
WORKDIR /workspace
CMD ["/usr/local/bin/start.sh"]
