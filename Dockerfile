FROM ubuntu:24.04
RUN apt-get update && apt-get install -y curl && rm -rf /var/lib/apt/lists/*
COPY health.sh /usr/local/bin/health.sh
RUN chmod +x /usr/local/bin/health.sh
ENTRYPOINT ["/usr/local/bin/health.sh"]
