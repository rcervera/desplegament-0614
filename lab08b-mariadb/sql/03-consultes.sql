-- Laboratori 8b · Consultes de comprovació
-- Ús, des de la VM:
--   docker exec -i mariadb sh -c 'exec mariadb -uroot -p"$MARIADB_ROOT_PASSWORD" biblioteca' < sql/03-consultes.sql
-- o enganxa-les a la pestanya SQL de phpMyAdmin.

-- Tots els llibres, del més antic al més nou
SELECT id, titol, autor, any_publicacio FROM llibres ORDER BY any_publicacio;

-- Només les novel·les (comprova que els accents i la ela geminada es veuen bé)
SELECT titol, autor FROM llibres WHERE genere = 'Novel·la';

-- Quants títols i exemplars hi ha de cada gènere
SELECT genere, COUNT(*) AS titols, SUM(exemplars) AS exemplars
FROM llibres GROUP BY genere ORDER BY titols DESC;

-- Socis per ordre d'alta
SELECT nom, cognoms, correu, data_alta FROM socis ORDER BY data_alta, cognoms;
