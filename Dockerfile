FROM debian:bullseye-slim

RUN apt-get update && \
    apt-get install -y --no-install-recommends \
      fortune-mod \
      fortunes \
      cowsay \
      netcat-openbsd \
      bash \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /usr/src/wisecow
COPY wisecow.sh .

RUN chmod +x wisecow.sh

EXPOSE 4499

CMD ["./wisecow.sh"]

