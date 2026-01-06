FROM almalinux:9.5

# 基本ツール
RUN dnf -y update && \
    dnf -y install epel-release && \
    dnf -y install https://rpms.remirepo.net/enterprise/remi-release-9.rpm && \
    dnf -y --allowerasing install \
      httpd httpd-tools \
      openssh-server \
      curl unzip git tar \
      ca-certificates \
      && dnf clean all

# PHP (Laravel 11 を想定して 8.2)
RUN dnf -y module reset php && \
    dnf -y module enable php:remi-8.2 && \
    dnf -y install \
      php php-cli php-fpm \
      php-mbstring php-xml php-json php-gd php-mysqlnd \
      php-opcache php-zip php-curl php-intl php-bcmath php-soap \
      && dnf clean all

# Composer（公式インストーラ）
RUN curl -sS https://getcomposer.org/installer | php -- \
      --install-dir=/usr/local/bin --filename=composer && \
    composer --version


# .htaccess を有効にする（mod_rewrite）
# Almaのhttpdでは既に有効な場合もあるので「無ければ追記」方式にする
RUN grep -q '^LoadModule rewrite_module' /etc/httpd/conf.modules.d/00-base.conf || \
    echo 'LoadModule rewrite_module modules/mod_rewrite.so' >> /etc/httpd/conf.modules.d/00-base.conf

# SSH（不要なら削除推奨）
RUN ssh-keygen -A && \
    echo 'root:pass' | chpasswd

# 設定ファイル配置
COPY docker/web/php.ini /etc/php.ini
COPY docker/web/php-fpm-www.conf /etc/php-fpm.d/www.conf
COPY docker/web/entrypoint.sh /usr/local/bin/entrypoint.sh
COPY docker/web/.env /var/www/.env
COPY docker/web/apache-laravel.conf /etc/httpd/conf.d/apache-laravel.conf
COPY docker/web/autoload.php /var/www/autoload.php
		
RUN chmod +x /usr/local/bin/entrypoint.sh && \
    mkdir -p /var/www/appsrc && \
    chown -R apache:apache /var/www && \
    mkdir -p /run/httpd /run/php-fpm

# Laravel置き場
RUN mkdir -p /var/www/appsrc && chown -R apache:apache /var/www

# pid / socket 用
RUN mkdir -p /run/httpd /run/php-fpm

EXPOSE 80 22
ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
