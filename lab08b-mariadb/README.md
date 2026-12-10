# Laboratori 8b · MariaDB i phpMyAdmin amb imatges pròpies, volum i xarxa

Una base de dades `biblioteca` en **MariaDB**, amb les dades en un **volum amb nom**,
gestionable des del navegador amb **phpMyAdmin**. Es fa en dues parts:

- **Part A** – només MariaDB: imatge pròpia, volum, persistència i còpia de seguretat.
- **Part B** – phpMyAdmin: segona imatge, xarxa de Docker i accés des del navegador.

```
lab08b-mariadb/
├── mariadb/
│   ├── Dockerfile               # mariadb:11.4 + utf8mb4 + initdb
│   ├── conf/utf8mb4.cnf         # joc de caràcters
│   └── initdb/                  # s'executen SOLS el primer cop (volum buit)
│       ├── 01-crear-taules.sql  # BD biblioteca, taules llibres i socis
│       └── 02-inserts.sql       # 8 llibres i 6 socis
├── phpmyadmin/                  # (part B)
│   ├── Dockerfile               # phpmyadmin:5.2 + PMA_HOST=mariadb
│   └── config.user.inc.php      # català, 50 files per pàgina...
└── sql/
    └── 03-consultes.sql         # consultes de comprovació
```

Totes les ordres s'executen a la VM, des de `~/desplegament-0614/lab08b-mariadb`.

## Part A · MariaDB

```sh
docker build -t bd-mariadb:1.0 ./mariadb
docker volume create dades_mariadb
docker run -d --name mariadb \
  -e MARIADB_ROOT_PASSWORD=secret1234 \
  -e MARIADB_DATABASE=biblioteca \
  -e MARIADB_USER=daw1 -e MARIADB_PASSWORD=daw1234 \
  -v dades_mariadb:/var/lib/mysql \
  bd-mariadb:1.0
docker logs -f mariadb      # espera "ready for connections" ... port: 3306 (Ctrl+C)

docker exec -it mariadb mariadb -uroot -p biblioteca -e "SHOW TABLES; SELECT COUNT(*) FROM llibres;"
docker exec -i mariadb sh -c 'exec mariadb -uroot -p"$MARIADB_ROOT_PASSWORD" biblioteca' < sql/03-consultes.sql
```

Prova de persistència (els scripts d'`initdb/` **no** es tornen a executar):

```sh
docker rm -f mariadb
docker run -d --name mariadb -e MARIADB_ROOT_PASSWORD=secret1234 \
  -v dades_mariadb:/var/lib/mysql bd-mariadb:1.0
```

Còpia de seguretat:

```sh
mkdir -p ~/backups
docker exec mariadb sh -c 'exec mariadb-dump -uroot -p"$MARIADB_ROOT_PASSWORD" biblioteca' > ~/backups/biblioteca.sql
```

Restaurar-la (per exemple, en un volum nou després de perdre l'original):

```sh
docker exec -i mariadb sh -c 'exec mariadb -uroot -p"$MARIADB_ROOT_PASSWORD" biblioteca' < ~/backups/biblioteca.sql
```

## Part B · phpMyAdmin

Regla de VirtualBox (Xarxa › Adaptador 1 (NAT) › Avançat › Reenviament de ports):

| Nom     | Protocol | IP amfitrió | Port amfitrió | Port convidat |
|---------|----------|-------------|---------------|---------------|
| pma8180 | TCP      | 127.0.0.1   | 8180          | 8180          |

```sh
docker build -t pma-daw:1.0 ./phpmyadmin
docker network create xarxa-bd
docker network connect xarxa-bd mariadb     # el contenidor de la part A entra a la xarxa
docker run -d --name phpmyadmin --network xarxa-bd -p 8180:80 pma-daw:1.0
```

Navegador de l'amfitrió: <http://localhost:8180> · usuari `daw1` / `daw1234` (o `root` / `secret1234`).

A partir d'ara, MariaDB es crea directament a la xarxa:

```sh
docker rm -f mariadb
docker run -d --name mariadb --network xarxa-bd -e MARIADB_ROOT_PASSWORD=secret1234 \
  -v dades_mariadb:/var/lib/mysql bd-mariadb:1.0
```

## Neteja

```sh
docker rm -f phpmyadmin mariadb
docker volume rm dades_mariadb
docker network rm xarxa-bd
docker rmi bd-mariadb:1.0 pma-daw:1.0
```
