FROM mysql:8.4

ENV MYSQL_ROOT_PASSWORD=${MYSQL_ROOT_PASSWORD:-moneypine2024}
ENV MYSQL_DATABASE=proyecto_finansas

# El init.sql se ejecuta automáticamente en el primer arranque
COPY init.sql /docker-entrypoint-initdb.d/01-init.sql

EXPOSE 3306
