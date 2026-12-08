#!/bin/bash
set -e

if [ -n "$DB_USER" ]; then
    sed -i "s/^db_user = .*/db_user = $DB_USER/" "$ODOO_RC"
fi

if [ -n "$DB_PASSWORD" ]; then
    sed -i "s/^db_password = .*/db_password = $DB_PASSWORD/" "$ODOO_RC"
fi

if [ -n "$DB_HOST" ]; then
    sed -i "s/^db_host = .*/db_host = $DB_HOST/" "$ODOO_RC"
fi

if [ -n "$DB_NAME" ]; then
    sed -i "s/^db_name = .*/db_name = $DB_NAME/" "$ODOO_RC"
fi

if [ -n "$ADMIN_PASSWORD" ]; then
    sed -i "s/^admin_passwd = .*/admin_passwd = $ADMIN_PASSWORD/" "$ODOO_RC"
fi

exec "$@"
