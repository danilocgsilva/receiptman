# FROM debian:bookworm-slim
FROM ubuntu:24.04

RUN apt-get update
RUN apt-get upgrade -y
RUN apt-get install -y \
    curl \
    git \
    zip \
    lsb-release \
    ca-certificates \
    apt-transport-https \
    software-properties-common \
    dos2unix

RUN add-apt-repository ppa:ondrej/php
RUN apt update

RUN curl -sSLo /tmp/debsuryorg-archive-keyring.deb https://packages.sury.org/debsuryorg-archive-keyring.deb
RUN dpkg -i /tmp/debsuryorg-archive-keyring.deb
RUN sh -c 'echo "deb [signed-by=/usr/share/keyrings/deb.sury.org-php.gpg] https://packages.sury.org/php/ $(lsb_release -sc) main" > /etc/apt/sources.list.d/php.list'

RUN apt update
RUN apt install php8.5-cli php8.5-mysql php8.5-xdebug php8.5-curl php8.5-zip php8.5-xml php8.5-mbstring -y

RUN curl -sS https://getcomposer.org/installer | php -- --install-dir=/usr/bin/ --filename=composer
COPY ./config/xdebug.ini /etc/php/8.5/mods-available/
# COPY ./config/000-default.conf /etc/apache2/sites-available/000-default.conf
COPY ./config/startup.sh /startup.sh
RUN dos2unix /startup.sh
RUN chmod +x /startup.sh

CMD /startup.sh
