FROM debian:trixie-slim
ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y --no-install-recommends \
    apache2 \
    php \
    libapache2-mod-php \
    certbot \
    cron \
    curl \
    ca-certificates \
    git \
    cmake \
    make \
    xz-utils \
    && rm -rf /var/lib/apt/lists/*

COPY setup.sh /setup.sh
COPY entrypoint.sh /entrypoint.sh

RUN rm -rf /etc/apache2/sites-available/*
RUN rm -rf /var/www/html/*

# Load our content and configs
COPY apache/ /etc/apache2/sites-available/
COPY root/ /var/www/html/

# Starward
COPY starward/ /starward

RUN bash /setup.sh && rm /setup.sh

EXPOSE 80 443
ENTRYPOINT ["/entrypoint.sh"]
