# Laboratori 8b - phpMyAdmin configurat per connectar amb el contenidor mariadb
FROM phpmyadmin:5.2

# Nom del contenidor de la base de dades. No és cap secret, pot anar a la imatge.
# Funciona perquè els dos contenidors seran a la mateixa xarxa Docker (xarxa-bd).
ENV PMA_HOST=mariadb

# Mida màxima dels fitxers .sql que es poden importar des del navegador
ENV UPLOAD_LIMIT=64M

# Configuració pròpia de phpMyAdmin: la imatge oficial llegeix aquest fitxer si existeix
COPY config.user.inc.php /etc/phpmyadmin/config.user.inc.php

# phpMyAdmin (Apache + PHP) escolta pel port 80 del contenidor
EXPOSE 80
