FROM nginx:alpine
COPY index.html /usr/share/nginx/html/index.html
COPY entrypoint.sh /docker-entrypoint.d/40-instance-label.sh
RUN chmod +x /docker-entrypoint.d/40-instance-label.sh
EXPOSE 80
HEALTHCHECK --interval=30s --timeout=3s CMD wget -qO- http://localhost/ || exit 1
