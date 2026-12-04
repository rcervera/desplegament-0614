# Laboratori 10 - Introducció a Oracle Cloud: la web del Laboratori 4, publicada des d'OCI
FROM nginx:alpine

# Eines per diagnosticar des de dins del contenidor (com al Laboratori 4)
RUN apk add --no-cache curl nano

# Contingut del lloc web
COPY index.html /usr/share/nginx/html/index.html
COPY css/ /usr/share/nginx/html/css/
COPY img/ /usr/share/nginx/html/img/

EXPOSE 80
