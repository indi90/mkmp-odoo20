FROM python:3.12-slim-bookworm

ARG ODOO_VERSION=20.0
ARG ODOO_COMMIT=9a5d489a07592b19351ef66b6edb6f1a0ad1d884
ARG WKHTMLTOPDF_VERSION=0.12.6.1-3

ENV ODOO_RC=/etc/odoo/odoo.conf \
    ODOO_DATA_DIR=/var/lib/odoo

RUN set -eux; \
    apt-get update && apt-get install -y --no-install-recommends \
        build-essential \
        curl \
        fonts-dejavu-core \
        fonts-noto-cjk \
        gcc \
        git \
        gnupg2 \
        libffi-dev \
        libldap2-dev \
        libpq-dev \
        libsasl2-dev \
        libssl-dev \
        libxml2-dev \
        libxslt1-dev \
        node-less \
        npm \
        postgresql-client \
        xfonts-75dpi \
        xfonts-base \
        zlib1g-dev \
    ; \
    curl -sSL https://github.com/wkhtmltopdf/packaging/releases/download/${WKHTMLTOPDF_VERSION}/wkhtmltox_${WKHTMLTOPDF_VERSION}.bookworm_amd64.deb -o /tmp/wkhtmltox.deb && \
    apt-get install -y --no-install-recommends /tmp/wkhtmltox.deb && \
    rm /tmp/wkhtmltox.deb; \
    npm install -g rtlcss; \
    apt-get purge -y --auto-remove build-essential gcc; \
    rm -rf /var/lib/apt/lists/*

RUN useradd -r -m -d ${ODOO_DATA_DIR} -s /bin/false odoo

RUN set -eux; \
    git clone --depth 1 --branch ${ODOO_VERSION} \
        https://github.com/odoo/odoo.git /opt/odoo; \
    cd /opt/odoo && git fetch --depth 1 origin ${ODOO_COMMIT} && git checkout ${ODOO_COMMIT}; \
    pip install --no-cache-dir -r /opt/odoo/requirements.txt; \
    pip install --no-cache-dir psycopg2-binary watchdog

RUN mkdir -p /etc/odoo /mnt/extra-addons ${ODOO_DATA_DIR}/filestore && \
    chown -R odoo:odoo /etc/odoo /mnt/extra-addons ${ODOO_DATA_DIR}

COPY odoo.conf /etc/odoo/odoo.conf
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

VOLUME ["${ODOO_DATA_DIR}"]

EXPOSE 8069 8072

USER odoo

ENTRYPOINT ["/entrypoint.sh"]
CMD ["/opt/odoo/odoo-bin", "-c", "/etc/odoo/odoo.conf"]
