#!/bin/bash
set -e

python3 - <<'PYEOF'
import configparser
import os
import sys

rc_path = os.environ.get("ODOO_RC", "/etc/odoo/odoo.conf")

config = configparser.RawConfigParser()
config.read(rc_path)

if not config.has_section("options"):
    print("FATAL: [options] section missing in " + rc_path, file=sys.stderr)
    sys.exit(1)

env_map = {
    "DB_USER": "db_user",
    "DB_PASSWORD": "db_password",
    "DB_HOST": "db_host",
    "DB_NAME": "db_name",
    "ADMIN_PASSWORD": "admin_passwd",
}

required = ["DB_USER", "DB_PASSWORD"]
missing = [k for k in required if not os.environ.get(k)]
if missing:
    print("FATAL: required env vars missing: " + ", ".join(missing), file=sys.stderr)
    sys.exit(1)

for env_key, conf_key in env_map.items():
    val = os.environ.get(env_key)
    if val is not None:
        config.set("options", conf_key, val)

with open(rc_path, "w") as f:
    config.write(f)
PYEOF

exec "$@"
