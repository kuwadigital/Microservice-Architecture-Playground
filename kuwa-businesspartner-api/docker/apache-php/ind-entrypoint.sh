#!/bin/sh
set -e

echo "Starting entrypoint script..."

groupmod --non-unique -g  $APACHE_WWW_DATA_GID www-data
usermod --non-unique --uid $APACHE_WWW_DATA_UID www-data
chown www-data:www-data /var/www

# enable xdebug remote config
if [ $APACHE_XDEBUG_ENABLED -ne 0 ]; then
	echo "[xdebug]" > /usr/local/etc/php/conf.d/docker-php-ext-xdebug.ini
	echo "zend_extension = xdebug.so" >> /usr/local/etc/php/conf.d/docker-php-ext-xdebug.ini
	echo "xdebug.max_nesting_level = 800" >> /usr/local/etc/php/conf.d/docker-php-ext-xdebug.ini
	echo "xdebug.idekey = $APACHE_XDEBUG_IDEKEY" >> /usr/local/etc/php/conf.d/docker-php-ext-xdebug.ini
	echo "xdebug.client_host = $APACHE_XDEBUG_CLIENT_HOST" >> /usr/local/etc/php/conf.d/docker-php-ext-xdebug.ini
	echo "xdebug.mode = $APACHE_XDEBUG_MODE" >> /usr/local/etc/php/conf.d/docker-php-ext-xdebug.ini
	echo "xdebug.client_port = $APACHE_XDEBUG_PORT" >> /usr/local/etc/php/conf.d/docker-php-ext-xdebug.ini
	echo "xdebug.remote_handler = dbgp" >> /usr/local/etc/php/conf.d/docker-php-ext-xdebug.ini
	echo "xdebug.discover_client_host = 0" >> /usr/local/etc/php/conf.d/docker-php-ext-xdebug.ini
	echo "xdebug.output_dir = '$APACHE_XDEGUG_OUTPUT_DIR'" >> /usr/local/etc/php/conf.d/docker-php-ext-xdebug.ini
	echo "debug.log = '$APACHE_XDEGUG_OUTPUT_DIR/xdebug.log'" >> /usr/local/etc/php/conf.d/docker-php-ext-xdebug.ini
	echo "xdebug.cli_color = 1" >> /usr/local/etc/php/conf.d/docker-php-ext-xdebug.ini
	echo "xdebug.show_local_vars = 1" >> /usr/local/etc/php/conf.d/docker-php-ext-xdebug.ini
	
	# config for profiling mode
	echo "xdebug.profiler_output_name = cachegrind.out.%c-%t" >> /usr/local/etc/php/conf.d/docker-php-ext-xdebug.ini

	# config for trace mode
	echo "xdebug.trace_output_name = 'trace.%c-%t'" >> /usr/local/etc/php/conf.d/docker-php-ext-xdebug.ini
	echo "xdebug.trace_format = 0" >> /usr/local/etc/php/conf.d/docker-php-ext-xdebug.ini
	echo "xdebug.collect_return = true" >> /usr/local/etc/php/conf.d/docker-php-ext-xdebug.ini
	echo "xdebug.trace_options = 1" >> /usr/local/etc/php/conf.d/docker-php-ext-xdebug.ini

	if [ $APACHE_XDEBUG_SESSION_CLI -ne 0 ]; then
		echo "xdebug.start_with_request = yes" >> /usr/local/etc/php/conf.d/docker-php-ext-xdebug.ini
	else
		echo "xdebug.start_with_request = default" >> /usr/local/etc/php/conf.d/docker-php-ext-xdebug.ini
	fi

else
	rm -f /usr/local/etc/php/conf.d/docker-php-ext-xdebug.ini
fi

# enable php dev config
if [ $APACHE_PHPDEV_ENABLED -ne 0 ]; then
	echo "[PHP]" > /usr/local/etc/php/conf.d/z99-php-additional.ini
	echo "error_reporting = E_ALL" >> /usr/local/etc/php/conf.d/z99-php-additional.ini
	echo "display_errors = On" >> /usr/local/etc/php/conf.d/z99-php-additional.ini
	echo "display_startup_errors = On" >> /usr/local/etc/php/conf.d/z99-php-additional.ini
else
	rm -f /usr/local/etc/php/conf.d/z99-php-additional.ini
fi


for f in /docker-entrypoint.d/*; do
    case "$f" in
        *.sh)     echo "$0: running $f"; . "$f" ;;
        *)        echo "$0: ignoring $f" ;;
    esac
    echo
done


exec "$@"