# Laboratori 10 · Introducció a Oracle Cloud: xarxa virtual, màquina i contenidor

```
lab10-oci/
├── Dockerfile        # nginx:alpine + curl i nano, com la versió final del Laboratori 4
├── .dockerignore
├── index.html        # canvia NOM COGNOM pel teu nom
├── css/
│   └── estils.css
└── img/
    └── logo.png
```

És una alternativa a portar la carpeta `~/mon-nginx` del Laboratori 4 amb `scp` (apartat 8): la clones directament a la màquina d'Oracle.

## Posar-lo en marxa

Totes les ordres s'executen a la màquina d'Oracle Cloud, després de connectar-t'hi per SSH.

```sh
# 1. Descarregar el repositori (si no tens git: sudo apt install -y git)
git clone https://github.com/rcervera/desplegament-0614.git
cd desplegament-0614/lab10-oci

# 2. Posar-hi el teu nom
nano index.html

# 3. Imatge i contenidor
docker build -t mon-nginx:1.2 .
docker run -d --name web-nginx --restart unless-stopped -p 80:80 mon-nginx:1.2

curl -I http://localhost
```

Obre `http://IP_PUBLICA` al navegador. Cal tenir el port 80 obert a la security list (apartat 3.1).

Funciona igual en una màquina AMD (`VM.Standard.E2.1.Micro`, `E5.Flex`) que en una ARM (`VM.Standard.A1.Flex`): `nginx:alpine` és multiarquitectura.

Neteja: `docker rm -f web-nginx`
