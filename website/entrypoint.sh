#!/bin/bash
set -e

DOMAIN="darktree.net"
EMAIL="maks@$DOMAIN"
CERT="/etc/letsencrypt/live/$DOMAIN/fullchain.pem"

MAIL_DOMAIN="mail.$DOMAIN"
MAIL_CERT="/etc/letsencrypt/live/$MAIL_DOMAIN/fullchain.pem"
MAIL_KEY="/etc/letsencrypt/live/$MAIL_DOMAIN/privkey.pem"

apache2ctl -D FOREGROUND &
APACHE_PID=$!

trap 'kill "$APACHE_PID" 2>/dev/null || true' EXIT

if [ "$CERTBOT" == "true" ]; then

	# Give apache2 a chance to start before we try getting the certificate
	until curl -fsS http://localhost/ > /dev/null; do
		sleep 1
	done

	if [ ! -f "$CERT" ]; then
		echo "Requesting Let's Encrypt $DOMAIN certificate..."

		until certbot certonly \
		    --non-interactive \
		    --agree-tos \
		    --webroot \
		    -w /var/www/html \
		    --email "$EMAIL" \
		    -d "$DOMAIN" \
		    -d "git.$DOMAIN"; do

		    echo "Certificate request failed. Retrying in 800 seconds..."
		    sleep 800
		done
	fi

	# Enable SSL site
	a2ensite darktree-le-ssl.conf
	a2ensite forgejo-ssl.conf

	cat > /etc/apache2/sites-available/darktree-rewrite.conf <<'EOF'
	RewriteEngine On
	RewriteCond %{REQUEST_URI} !^/\.well-known/acme-challenge/
	RewriteCond %{SERVER_NAME} ^(darktree\.net|git\.darktree\.net)$
	RewriteRule ^ https://%{SERVER_NAME}%{REQUEST_URI} [END,NE,R=permanent]
EOF

	if [ ! -f "$MAIL_CERT" ] || [ ! -f "$MAIL_KEY" ]; then
		echo "Requesting Let's Encrypt $MAIL_DOMAIN certificate..."

        until certbot certonly \
		    --non-interactive \
            --agree-tos \
            --webroot \
            -w /var/www/html \
            --email "$EMAIL" \
            --cert-name "$MAIL_DOMAIN" \
            -d "$MAIL_DOMAIN"; do

		    echo "Certificate request failed. Retrying in 800 seconds..."
		    sleep 800
		done
    fi

	# Schedule certificate renewal, mailserver should detect those on its own
	echo '0 */12 * * * root certbot renew --quiet --deploy-hook "apache2ctl -k graceful"' > /etc/cron.d/certbot-renew
	chmod 0644 /etc/cron.d/certbot-renew

	echo "SSL certificate is available."
else
	echo "SSL certificate is NOT available."
fi

# Validate and reload Apache
apache2ctl configtest
apache2ctl -k graceful

cron
wait "$APACHE_PID"
