-- Laboratori 8b · Dades de prova (8 llibres i 6 socis)
-- S'executa automàticament després de 01-crear-taules.sql (ordre alfabètic).

USE biblioteca;

INSERT INTO llibres (titol, autor, any_publicacio, genere, exemplars) VALUES
('Mecanoscrit del segon origen', 'Manuel de Pedrolo',       1974, 'Ciència-ficció', 3),
('La plaça del Diamant',         'Mercè Rodoreda',          1962, 'Novel·la',       2),
('Solitud',                      'Víctor Català',           1905, 'Novel·la',       1),
('Pedra de tartera',             'Maria Barbal',            1985, 'Novel·la',       2),
('Jo confesso',                  'Jaume Cabré',             2011, 'Novel·la',       2),
('Canto jo i la muntanya balla', 'Irene Solà',              2019, 'Novel·la',       3),
('L''illa del tresor',           'Robert Louis Stevenson',  1883, 'Aventures',      2),
('Terra baixa',                  'Àngel Guimerà',           1897, 'Teatre',         1);

INSERT INTO socis (nom, cognoms, correu, data_alta) VALUES
('Laia',  'Puig Soler',    'laia.puig@exemple.cat',    '2025-09-15'),
('Marc',  'Ferrer Vidal',  'marc.ferrer@exemple.cat',  '2025-09-15'),
('Núria', 'Casals Roca',   'nuria.casals@exemple.cat', '2025-10-02'),
('Jordi', 'Martí Pons',    'jordi.marti@exemple.cat',  '2025-10-20'),
('Aina',  'Serra Bosch',   'aina.serra@exemple.cat',   '2026-01-08');

-- Sense data_alta: s'agafa la data d'avui (DEFAULT)
INSERT INTO socis (nom, cognoms, correu) VALUES
('Pol',   'Garcia Mas',    'pol.garcia@exemple.cat');
