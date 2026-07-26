-- Capítulo 4: Definición del nivel externo de un DBMS
-- Extracted from ApuntesFBD.md


-- Ejemplo:
CREATE VIEW VentasParis (codpro, codpie, codpj, cantidad, fecha) AS
SELECT codpro, codpie, codpj, cantidad, fecha
FROM ventas
WHERE (codpro, codpie, codpj) IN
    (SELECT codpro, codpie, codpj
    FROM proveedor, pieza, proyecto
    WHERE proveedor.ciudad='Paris' AND
          pieza.ciudad='Paris' AND
          proyecto.ciudad='Paris');

-- Ejemplo:
SELECT DISTINCT codpro
FROM VentasParis
WHERE codpj='J4';

-- Ejemplo de Inserción:
CREATE VIEW PiezasLondres AS
SELECT codpie, nompie, color, peso FROM Pieza
WHERE pieza.ciudad='Londres';

INSERT INTO PiezasLondres
VALUES('P9', 'Pieza 9', 'rojo', 90);

-- Ejemplo:
DROP VIEW VentasParis;

-- Exercise 4.1
CREATE VIEW ProveedoresLondres AS
SELECT codpro, nompro, ciudad
FROM proveedor
WHERE ciudad = 'Londres';

-- Exercise 4.2
CREATE VIEW NombresCiudadesProveedores AS
SELECT nompro, ciudad
FROM proveedor;

-- Exercise 4.3
CREATE VIEW ProveedoresPiezasGrises AS
SELECT proveedor.codpro, proveedor.nompro, proyecto.codpj
FROM proveedor
JOIN ventas ON proveedor.codpro = ventas.codpro
JOIN pieza ON ventas.codpie = pieza.codpie
JOIN proyecto ON ventas.codpj = proyecto.codpj
WHERE pieza.color = 'Gris';
