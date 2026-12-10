# Laboratori 10 · Docker al núvol amb Oracle Cloud (OCI)

Projecte de la **Part 2 (E3)**: una imatge pròpia que es construeix a la VM Alpine, es publica a Docker Hub i la màquina d'Oracle descarrega d'allà.

```
lab10-oci/
├── Dockerfile        # nginx:alpine + curl i nano, com la versió final del Laboratori 4
├── .dockerignore     # el README no entra a la imatge
├── index.html        # canvia NOM COGNOM pel teu nom
├── css/
│   └── estils.css
└── img/
    └── logo.png
```

Canvia `USUARI` pel teu usuari de Docker Hub a totes les ordres.

## 1. Construir i publicar (VM Alpine)

```sh
cd ~/desplegament-0614 && git pull      # o: git clone https://github.com/rcervera/desplegament-0614.git
cd lab10-oci
nano index.html                         # el teu nom i la targeta «Infraestructura»

docker build -t USUARI/lab10-oci:1.0 .
docker run -d --rm --name prova -p 8081:80 USUARI/lab10-oci:1.0
curl -s http://localhost:8081 | grep nom
docker stop prova

docker login -u USUARI                  # contrasenya: un Personal access token de Docker Hub
docker push USUARI/lab10-oci:1.0
docker image inspect --format '{{.Os}}/{{.Architecture}}' USUARI/lab10-oci:1.0   # linux/amd64
```

## 2. Desplegar (màquina d'Oracle Cloud, per SSH)

```sh
docker run -d --name app -p 8080:80 --restart unless-stopped USUARI/lab10-oci:1.0
docker ps
docker logs app
```

Afegeix a la security list una regla d'entrada TCP per al port **8080** (Source CIDR `0.0.0.0/0`, *Source Port Range* buit) i obre `http://IP_PUBLICA:8080`. No cal cap regla `iptables`: el port publicat per Docker passa per la cadena FORWARD.

A la **Part 3 (E4)**, la mateixa imatge `USUARI/lab10-oci:1.0` es desplega amb Container Instances (port 80, sense `-p`).

## Arquitectura

La imatge construïda a la VM Alpine és `amd64`: funciona a `VM.Standard.E5.Flex`, `E4.Flex` i `E2.1.Micro`. Per a una màquina ARM (`VM.Standard.A1.Flex`) cal una imatge multiarquitectura (ampliació opcional de l'E3):

```sh
su -c "apk add docker-cli-buildx"
docker run --privileged --rm tonistiigi/binfmt --install all
docker buildx create --name multi --use
docker buildx build --platform linux/amd64,linux/arm64 -t USUARI/lab10-oci:1.0 --push .
docker buildx imagetools inspect USUARI/lab10-oci:1.0
```

## Neteja

```sh
docker rm -f app
```
