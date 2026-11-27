# Laboratori 8b - MariaDB amb les dades en un volum amb nom
FROM mariadb:11.4

# Zona horària del servidor (NOW(), CURRENT_DATE...)
ENV TZ=Europe/Madrid

# Configuració pròpia: utf8mb4 perquè els accents es desin i es vegin bé
COPY conf/utf8mb4.cnf /etc/mysql/conf.d/utf8mb4.cnf

# Scripts d'inicialització: MariaDB els executa SOLS, i només la primera
# vegada que arrenca amb el volum de dades buit
COPY initdb/ /docker-entrypoint-initdb.d/

# Les dades de MariaDB han de viure fora del contenidor, en un volum
VOLUME /var/lib/mysql

EXPOSE 3306

# Les contrasenyes NO van aquí: es passen amb -e MARIADB_ROOT_PASSWORD=... al docker run
