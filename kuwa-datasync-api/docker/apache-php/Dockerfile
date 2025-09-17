FROM php:8.2.21-fpm-bookworm as base

USER root

ENV TZ=Europe/Berlin
ENV LC_ALL=de_DE.UTF-8
ENV LANG=de_DE.UTF-8
ENV LANGUAGE=de_DE.UTF-8

ENV APP_DIR=/var/www/html/current
ENV APACHE_XDEBUG_ENABLED=0
ENV APACHE_XDEBUG_IDEKEY=PHPSTORM
ENV APACHE_XDEBUG_PORT=9003
ENV APACHE_XDEBUG_MODE=develop,debug
ENV APACHE_PHPDEV_ENABLED=0
ENV APACHE_XDEBUG_CLIENT_HOST=host.docker.internal
ENV APACHE_XDEGUG_OUTPUT_DIR=/tmp
ENV APACHE_XDEBUG_SESSION_CLI=0

# Set rights (change uid and gid for www-data user)
ENV APACHE_WWW_DATA_UID=33
ENV APACHE_WWW_DATA_GID=33

# General setup
RUN apt-get update && apt-get install -qy \
        locales \
    && echo "LC_ALL=de_DE.UTF-8" >> /etc/environment \
    && echo "de_DE.UTF-8 UTF-8" >> /etc/locale.gen \
    && echo "en_US.UTF-8 UTF-8" >> /etc/locale.gen \
    && echo "LANG=de_DE.UTF-8" > /etc/locale.conf \
    && locale-gen de_DE.UTF-8 \
    && update-locale LANG=de_DE.UTF-8 \
# Install dependencies
    && apt-get install -qy \
        libvpx-dev libjpeg-dev libpng-dev libxpm-dev \
        libfreetype6-dev libjpeg62-turbo-dev libcurl4-gnutls-dev \
        libmcrypt-dev  libexpat1-dev libbz2-dev unixodbc-dev \
		libpng-dev libxml2-dev zlib1g-dev libicu-dev libtidy-dev libonig-dev libpq-dev \
		libldap2-dev libzip-dev  \
# Install tools
		libmcrypt4 libxml2-utils apt-transport-https \
		zip unzip git imagemagick sudo  bison byacc \
        mariadb-client wget \
# Install cron service
        cron \
# setup multi service in one docker container
		supervisor \
# install gosu
        gosu \
# install apache
        apache2 \
    # create default ssl certificat
        ssl-cert \
    && export DEBIAN_FRONTEND="noninteractive" \
    && make-ssl-cert generate-default-snakeoil --force-overwrite \
# Set proxy for pecl
    && if [ "x$http_proxy" != "x" ] ; then  pear config-set http_proxy $http_proxy; fi \
# Install php extensions
    && docker-php-ext-install -j4 mbstring opcache xml bz2 iconv mysqli pdo pdo_mysql intl soap gd zip  \
    && docker-php-ext-configure gd --with-jpeg=/usr/include/ --with-freetype=/usr/include/ \
    && docker-php-ext-install -j4 gd \
    && docker-php-ext-configure ldap --with-libdir=lib/x86_64-linux-gnu \
    && docker-php-ext-install ldap \
# Install Memcached / php-memcached
    && apt-get install -qy \
        memcached libmemcached11 libmemcachedutil2 build-essential libmemcached-dev libz-dev \
    && pecl install memcached-3.2.0 \
    && docker-php-ext-enable memcached \
    # Install APCu
    && pecl install apcu-5.1.22 \
    && docker-php-ext-enable apcu \
# Install XDEBUG
    && pecl install xdebug-3.2.0 \
# Install PHP Driver for SQL Server
    && apt-get install -my wget gnupg \
    && DEBIAN_FRONTEND=noninteractive \
    && apt-get install -y apt-transport-https \
    && apt-get install -y --no-install-recommends curl libc6 g++ libssl1.0 \
    && export $(grep VERSION_ID /etc/os-release | sed -e 's/\"//g') \
    && curl -sSL https://packages.microsoft.com/keys/microsoft.asc | gpg --dearmor | sudo tee /usr/share/keyrings/microsoft-prod.gpg > /dev/null \
	&& curl -s https://packages.microsoft.com/keys/microsoft.asc | apt-key add - \
	&& curl https://packages.microsoft.com/config/debian/${VERSION_ID}/prod.list > /etc/apt/sources.list.d/mssql-release.list \
	&& apt-get update \
    && ACCEPT_EULA=Y apt-get install -y --no-install-recommends unixodbc odbcinst1debian2 unixodbc-dev msodbcsql18 mssql-tools18 \
    && echo 'export PATH="$PATH:/opt/mssql-tools/bin"' >> ~/.bash_profile \
    && echo 'export PATH="$PATH:/opt/mssql-tools/bin"' >> ~/.bashrc \
    && /bin/bash -c "source  ~/.bashrc" \
    && pecl install pdo_sqlsrv-5.12.0 \
    && docker-php-ext-enable pdo_sqlsrv \
    && pecl install sqlsrv-5.12.0  \
    && docker-php-ext-enable sqlsrv \
# Install Imagemagick & PHP Imagick ext
    && apt-get install -qy \
        libmagickwand-dev --no-install-recommends \
    && pecl install imagick-3.7.0 \
	&& docker-php-ext-enable imagick \
# install php redis
    && pecl install redis-5.3.7 \
    && docker-php-ext-enable redis \
#php composer install
    && curl -sS https://getcomposer.org/installer | php -- --install-dir=/usr/local/bin --filename=composer --version=2.5.1 \
# Configure Apache2
	&& a2enmod ssl \
    && a2enmod rewrite \
    && a2enmod headers \
    && a2enmod expires \
	&& a2enmod http2 \
    && a2enmod proxy_fcgi \
    && a2ensite default-ssl.conf \
    && a2dismod autoindex -f \
# Cleanup
    && apt-get autoremove -y \
    && apt-get clean \
    && pear config-set http_proxy "" \
    && rm -rf /tmp/pear \
    && rm -rf /var/lib/apt/lists/*

# install librdkafka library from source
RUN cd /tmp && git clone --branch v1.8.2 https://github.com/confluentinc/librdkafka
RUN cd /tmp/librdkafka && ./configure && make && make install
RUN rm -rf /tmp/librdkafka
RUN pecl install rdkafka && docker-php-ext-enable rdkafka 

# Copy supervisord config file
COPY ./conf/supervisord/supervisord.conf /etc/supervisor/conf.d/supervisord.conf

# Copy php config files
COPY ./conf/php/php-additional.ini /usr/local/etc/php/conf.d/z10-php-additional.ini

# Copy php-fpm config files
COPY ./conf/php-fpm/global.conf /usr/local/etc/php-fpm.d/z10-global.conf
COPY ./conf/php-fpm/www-pool.conf /usr/local/etc/php-fpm.d/zz-docker.conf

# Copy apache config files
COPY ./conf/apache/apache2-vhost.conf /etc/apache2/sites-available/z10-apache2-vhost.conf
COPY ./conf/apache/apache2-conf-security.conf /etc/apache2/conf-available/z10-apache2-conf-security.conf
COPY ./conf/apache/apache2-conf-additional.conf /etc/apache2/conf-available/z11-apache2-conf-additional.conf
COPY --chmod=0755 ./conf/apache/apache2-foreground /usr/local/bin/
COPY --chmod=0744 ./ind-entrypoint.sh /usr/local/bin/ind-entrypoint.sh

# Enable apache config
RUN a2ensite z10-apache2-vhost.conf \
	&& a2enconf z10-apache2-conf-security.conf z11-apache2-conf-additional.conf

ENTRYPOINT ["/usr/local/bin/ind-entrypoint.sh"]

CMD ["/usr/bin/supervisord"]

# Set workdir
WORKDIR $APP_DIR

FROM base as dev

RUN curl -1sLf 'https://dl.cloudsmith.io/public/symfony/stable/setup.deb.sh' | sudo -E bash \
	&& apt update && apt install -y \
		symfony-cli
