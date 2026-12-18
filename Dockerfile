FROM nginx:alpine

# Порт по умолчанию для большинства PaaS-хостингов (Amvera, Timeweb, Dockhost)
ENV PORT=8080
# Секретный путь (должен совпадать с path в Xray на сервере и в клиенте)
ENV SECRET_PATH=/api/v3/drive/sync
# Адрес вашего нидерландского VPS (например: https://xn----7sbfkf5bif1g.com или https://IP:443)
ENV UPSTREAM_URL=https://example.com

COPY nginx.conf.template /etc/nginx/templates/default.conf.template
COPY index.html /usr/share/nginx/html/index.html

EXPOSE 8080
