ARG ODOO_VERSION=20.0
FROM odoo:${ODOO_VERSION}

HEALTHCHECK --interval=30s --timeout=5s --start-period=60s --retries=3 \
    CMD curl -fsS --max-time 4 http://localhost:8069/web/health || exit 1

# image Odoo عاملة /mnt/extra-addons كـ VOLUME، والـ volume القديم كان بيفضل شغال بالكود القديم بعد التحديث.
# عشان كده الموديولات في فولدر تاني. و/etc/odoo ملك root، فالتعديل محتاج USER root
USER root
RUN sed -i 's#^addons_path.*#addons_path = /opt/odoo_addons#' /etc/odoo/odoo.conf
USER odoo

# آخر طبقة: الموديولات هي اللي بتتغير، فالـ build بيعيد الطبقة دي بس
COPY --chown=odoo:odoo ./odoo_addons /opt/odoo_addons
