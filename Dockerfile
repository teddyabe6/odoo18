FROM odoo:18.0

USER root


# Install qifparse safely, bypassing system protection

RUN pip3 install --no-cache-dir python-docx --break-system-packages

RUN pip3 install --no-cache-dir qifparse --break-system-packages

RUN pip3 install --no-cache-dir pandas --break-system-packages

# Switch back to odoo user for security
USER odoo
