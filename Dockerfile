FROM debian:12-slim

RUN apt-get update \
    && apt-get install -y \
    wget gnupg2 ca-certificates \
    && rm -rf /var/lib/apt/lists/*

RUN wget https://spideroak.com/release/spideroak/deb_x64 \
    && dpkg -i ./deb_x64 || apt-get install -f -y \
    && rm -f ./deb_x64

COPY run.sh /run.sh
RUN chmod +x /run.sh

ENTRYPOINT ["/run.sh"]
ENV HOME=/spideroak
ENV HEADLESS=true
