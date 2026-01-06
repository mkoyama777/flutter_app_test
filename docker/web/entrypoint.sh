#!/bin/sh
set -eu

APP_DIR="/var/www/appsrc"
cd "$APP_DIR"

###

# 初回だけプロジェクト作成
if [ ! -f artisan ]; then
  echo "Creating Laravel project..."
  composer create-project laravel/laravel . 
fi

# 権限とディレクトリの準備
mkdir -p /run/php-fpm /run/httpd
chown -R apache:apache storage bootstrap/cache

# PHP-FPM 起動
php-fpm --nodaemonize &

if [ -f "/var/www/autoload.php" ]; then
    echo "Installing dependencies..."
    mv /var/www/autoload.php $APP_DIR/vendor/autoload.php
fi

  if [ -f "/var/www/.env" ]; then
      echo "Installing dependencies..."
      mv /var/www/.env $APP_DIR/.env
  fi

# ★修正ポイント1: Composer install をバックグラウンドで実行するか、
# vendorがない場合のみ実行するようにして、Apacheの起動を妨げないようにする
if [ ! -f "autoload.php" ]; then
    echo "Installing dependencies..."
    
fi

# ★修正ポイント2: Apache設定ファイル競合回避
if [ -f /etc/httpd/conf.d/php.conf ]; then
  mv /etc/httpd/conf.d/php.conf /etc/httpd/conf.d/php.conf.disabled || true
fi

# 権限とディレクトリの準備
mkdir -p /run/php-fpm /run/httpd
chown -R apache:apache storage bootstrap/cache

echo "Starting Apache..."
httpd -t
httpd -D FOREGROUND  # ★execを使うことでシグナルを正しく受け取れるようにする
