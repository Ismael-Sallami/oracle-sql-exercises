-- Capítulo 5: Introducción a la administración: el catálogo y gestión de privilegios
-- Extracted from ApuntesFBD.md


-- Exercise 5.1
CREATE TABLE ejemplo (
    id NUMBER PRIMARY KEY,
    nombre VARCHAR2(50)
);

GRANT SELECT ON ejemplo TO usuario2;

-- Exercise 5.2
REVOKE SELECT ON ejemplo FROM usuario2;

-- Exercise 5.3
GRANT SELECT ON ejemplo TO usuario2 WITH GRANT OPTION;

-- Exercise 5.4
REVOKE SELECT ON ejemplo FROM usuario1;
