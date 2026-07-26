-- Capítulo 3 Realización de consultas a una base de datos
-- Extracted from ApuntesFBD.md


-- La sentencia de consulta SELECT — syntax, not runnable
-- SELECT [DISTINCT | ALL]
--   expresión [AS alias_columna]
--   [, expresión [AS alias_columna] ...]
-- FROM [esquema.]tabla_o_vista [AS alias_tabla]
-- [WHERE condición]
-- [GROUP BY expresión [, expresión ...]]
-- [HAVING condición]
-- [{UNION | UNION ALL | INTERSECT | MINUS} <SELECT instrucción>]
-- [ORDER BY expresión [ASC | DESC] ...];

-- Exercise 3.2
SELECT codcomponente FROM ventas;

-- Exercise 3.2
SELECT DISTINCT codcomponente FROM ventas;

-- Exercise 3.3
SELECT * FROM pieza
WHERE ciudad = 'Madrid' AND (color = 'Gris' OR color = 'Rojo');

-- Exercise 3.4
SELECT * FROM ventas
WHERE cantidad BETWEEN 200 AND 300;

-- El operador `LIKE` y los caracteres comodín `_` y `%`
SELECT nompro, ciudad FROM proveedor
WHERE ciudad LIKE 'L%';

-- Exercise 3.5
SELECT * FROM pieza
WHERE nompie LIKE '%tornillo%' OR nompie LIKE '%Tornillo%';

-- Uso de operadores aritméticos y funciones numéricas
SELECT cantidad/12 AS docenas,
       ROUND(cantidad/12, 3) AS docenas_redondeadas,
       TRUNC(cantidad/12, 3) AS docenas_truncadas,
       FLOOR(cantidad/12) AS docenas_inferior,
       CEIL(cantidad/12) AS docenas_superior
FROM ventas
WHERE (cantidad/12) > 10;

-- Comparación con el valor nulo: operador `IS [NOT] NULL`
SELECT codpro, nompro FROM proveedor
WHERE status IS NOT NULL;

-- Consultas sobre el catálogo
SELECT table_name
FROM USER_TABLES;

-- Ejemplo 3.7: Mostrar la información de todas las tablas denominadas `ventas` a las que tienes acceso
SELECT table_name
FROM ALL_TABLES
WHERE TABLE_NAME LIKE '%ventas';

-- Exercise 3.6
-- Usando UPPER
SELECT table_name
FROM ALL_TABLES
WHERE UPPER(table_name) = 'VENTAS';

-- Usando LOWER
SELECT table_name
FROM ALL_TABLES
WHERE LOWER(table_name) = 'ventas';

-- Operadores AR sobre conjuntos en SQL — syntax, not runnable
-- <SELECT instruccion>
--   UNION | UNION ALL | INTERSECT | MINUS
-- <SELECT instruccion>

-- Ejemplo 3.8: Ciudades donde viven proveedores con `status > 2` en las que no se fabrica la pieza `'P1'`
(SELECT DISTINCT ciudad FROM proveedor WHERE status > 2)
MINUS
(SELECT DISTINCT ciudad FROM pieza WHERE codpie = 'P1');

-- Exercise 3.7
(SELECT DISTINCT ciudad FROM proveedor WHERE status > 2)
INTERSECT
(SELECT DISTINCT ciudad FROM pieza WHERE codpie = 'P1');

-- Exercise 3.8
(SELECT DISTINCT codpj FROM ventas WHERE codpro = 'S1')
MINUS
(SELECT DISTINCT codpj FROM ventas WHERE codpro != 'S1');

-- Exercise 3.9
(SELECT DISTINCT ciudad FROM proveedor)
UNION
(SELECT DISTINCT ciudad FROM pieza)
UNION
(SELECT DISTINCT ciudad FROM proyecto);

-- Exercise 3.10
(SELECT ciudad FROM proveedor)
UNION ALL
(SELECT ciudad FROM pieza)
UNION ALL
(SELECT ciudad FROM proyecto);

-- Exercise 3.11
SELECT COUNT(*)
FROM ventas, proveedor;

-- Ejemplo 3.9: Mostrar las posibles ternas `(codpro, codpie, codpj)` tal que todos los implicados sean de la misma ciudad
SELECT codpro, codpie, codpj
FROM proveedor, proyecto, pieza
WHERE proveedor.ciudad = proyecto.ciudad
AND proyecto.ciudad = pieza.ciudad;

-- Ejemplo 3.10: Mostrar las ternas `(codpro, codpie, codpj)` tal que todos los implicados sean de Londres
SELECT codpro, codpie, codpj
FROM (SELECT * FROM proveedor WHERE ciudad = 'Londres') proveedor,
     (SELECT * FROM pieza WHERE ciudad = 'Londres') pieza,
     (SELECT * FROM proyecto WHERE ciudad = 'Londres') proyecto;

-- Exercise 3.12
SELECT codpro, codpie, codpj
FROM proveedor, proyecto, pieza, ventas
WHERE proveedor.ciudad = proyecto.ciudad
AND proyecto.ciudad = pieza.ciudad
AND ventas.codpro = proveedor.codpro
AND ventas.codpj = proyecto.codpj
AND ventas.codpie = pieza.codpie;

-- Ejemplo 3.11: Mostrar las posibles ternas `(codpro, codpie, codpj)` tal que todos los implicados sean de la misma ciudad (revisitando el ejemplo 3.9)
SELECT codpro, codpie, codpj
FROM proveedor S, proyecto Y, pieza P
WHERE S.ciudad = Y.ciudad
AND Y.ciudad = P.ciudad;

-- Exercise 3.13
SELECT A.codpro AS proveedor1, B.codpro AS proveedor2
FROM proveedor A, proveedor B
WHERE A.ciudad != B.ciudad;

-- Exercise 3.14
SELECT *
FROM pieza
WHERE peso = (SELECT MAX(peso) FROM pieza);

-- Ejemplo 3.12: Mostrar los nombres de proveedores y cantidad de aquellos que han realizado alguna venta en cantidad superior a 800 unidades
SELECT nompro, cantidad
FROM proveedor NATURAL JOIN (SELECT * FROM ventas WHERE cantidad > 800);

-- Ejemplo 3.12: Mostrar los nombres de proveedores y cantidad de aquellos que han realizado alguna venta en cantidad superior a 800 unidades
SELECT nompro, cantidad
FROM proveedor s, (SELECT * FROM ventas WHERE cantidad > 800) v
WHERE s.codpro = v.codpro;

-- Ejemplo 3.12: Mostrar los nombres de proveedores y cantidad de aquellos que han realizado alguna venta en cantidad superior a 800 unidades
SELECT nompro, cantidad
FROM proveedor s JOIN (SELECT * FROM ventas WHERE cantidad > 800) v
ON s.codpro = v.codpro;

-- Exercise 3.15
SELECT p.nompie
FROM proveedor s JOIN ventas v
ON s.codpro = v.codpro
JOIN pieza p
ON v.codpie = p.codpie
WHERE s.ciudad = 'Madrid';

-- Exercise 3.16
SELECT p.ciudad, p.codpie
FROM proveedor s JOIN ventas v
ON s.codpro = v.codpro
JOIN proyecto j
ON v.codpj = j.codpj
JOIN pieza p
ON v.codpie = p.codpie
WHERE s.ciudad = j.ciudad;

-- Ordenación de resultados en SQL — syntax, not runnable
-- SELECT [DISTINCT | ALL] expresion [alias_columna_expresion]
--   {,expresion [alias_columna_expresion]}
-- FROM [esquema.]tabla|vista [alias_tabla_vista]
-- [WHERE <condicion>]
-- ORDER BY expresion [ASC | DESC]{,expresion [ASC | DESC]}

-- Ejemplo 3.13: Encontrar los nombres de proveedores ordenados alfabéticamente
SELECT nompro
FROM proveedor
ORDER BY nompro;

-- Exercise 3.17
SELECT nompro
FROM proveedor;

-- Exercise 3.18
SELECT *
FROM ventas
ORDER BY cantidad ASC, fecha DESC;

-- Sintaxis general: — syntax, not runnable
-- SELECT <expresion>
-- FROM tabla
-- WHERE <expresion> OPERADOR <SELECT instruccion>;

-- Ejemplo: Encontrar las piezas suministradas por proveedores de Londres (sin usar reunión)
SELECT codpie
FROM ventas
WHERE codpro IN (SELECT codpro FROM proveedor WHERE ciudad = 'Londres');

-- Ejercicio: Mostrar las piezas vendidas por los proveedores de Madrid (usando `IN`)
SELECT codpie
FROM ventas
WHERE codpro IN (SELECT codpro FROM proveedor WHERE ciudad = 'Madrid');

-- Ejercicio: Encontrar los proyectos que están en una ciudad donde se fabrica alguna pieza
SELECT codpj
FROM proyecto
WHERE ciudad IN (SELECT ciudad FROM pieza);

-- Ejercicio: Encontrar los códigos de proyectos que no utilizan ninguna pieza roja suministrada por un proveedor de Londres
SELECT codpj
FROM proyecto
WHERE codpj NOT IN (
    SELECT codpj
    FROM ventas
    WHERE codpie IN (SELECT codpie FROM pieza WHERE color = 'Rojo')
    AND codpro IN (SELECT codpro FROM proveedor WHERE ciudad = 'Londres')
);

-- Ejemplo: Encontrar los proveedores que suministran la pieza `'P1'`
SELECT codpro
FROM proveedor
WHERE EXISTS (
    SELECT *
    FROM ventas
    WHERE ventas.codpro = proveedor.codpro
    AND ventas.codpie = 'P1'
);

-- Ejemplo: Mostrar el código de los proveedores cuyo estatus sea igual al del proveedor `'S3'`
SELECT codpro
FROM proveedor
WHERE status = (SELECT status FROM proveedor WHERE codpro = 'S3');

-- Ejemplo: Mostrar el código de las piezas cuyo peso es mayor que el peso de alguna pieza `'tornillo'`
SELECT codpie
FROM pieza
WHERE peso > ANY (SELECT peso FROM pieza WHERE nompie LIKE 'Tornillo%');

-- Ejercicio: Mostrar el código de las piezas cuyo peso es mayor que el peso de cualquier `'tornillo'`
SELECT codpie
FROM pieza
WHERE peso > ALL (SELECT peso FROM pieza WHERE nompie LIKE 'Tornillo%');

-- Ejercicio: Encontrar las piezas con peso máximo (comparar con otra solución)
SELECT codpie
FROM pieza
WHERE peso = (SELECT MAX(peso) FROM pieza);

-- Aproximación usando expresión equivalente en AR
(SELECT codpro FROM ventas)
MINUS
(SELECT codpro
 FROM (
   (SELECT v.codpro, p.codpie
    FROM (SELECT DISTINCT codpro FROM ventas) v,
         (SELECT codpie FROM pieza) p)
   MINUS
   (SELECT codpro, codpie FROM ventas)
 ));

-- Aproximación basada en el Cálculo Relacional
SELECT codpro
FROM proveedor
WHERE NOT EXISTS (
  SELECT *
  FROM pieza
  WHERE NOT EXISTS (
    SELECT *
    FROM ventas
    WHERE pieza.codpie = ventas.codpie
    AND proveedor.codpro = ventas.codpro
  )
);

-- Aproximación mixta usando `NOT EXISTS` y la diferencia relacional
SELECT codpro
FROM proveedor
WHERE NOT EXISTS (
  (SELECT DISTINCT codpie FROM pieza)
  MINUS
  (SELECT DISTINCT codpie FROM ventas WHERE proveedor.codpro = ventas.codpro)
);

-- Ejercicio: Encontrar los códigos de las piezas suministradas a todos los proyectos localizados en Londres
SELECT codpie
FROM pieza
WHERE NOT EXISTS (
  (SELECT codpj FROM proyecto WHERE ciudad = 'Londres')
  MINUS
  (SELECT codpj FROM ventas WHERE pieza.codpie = ventas.codpie)
);

-- Ejercicio: Encontrar aquellos proveedores que envían piezas procedentes de todas las ciudades donde hay un proyecto
SELECT codpro
FROM proveedor
WHERE NOT EXISTS (
  (SELECT DISTINCT ciudad FROM proyecto)
  MINUS
  (SELECT DISTINCT ciudad FROM pieza WHERE pieza.codpie IN (
    SELECT codpie FROM ventas WHERE proveedor.codpro = ventas.codpro
  ))
);

-- Ejemplo: Mostrar el máximo, el mínimo y el total de unidades vendidas
SELECT MAX(cantidad), MIN(cantidad), SUM(cantidad)
FROM ventas;

-- Ejemplo: Mostrar el máximo, el mínimo y el total de unidades vendidas
SELECT MAX(DISTINCT cantidad), MIN(DISTINCT cantidad), SUM(DISTINCT cantidad)
FROM ventas;

-- Ejercicio: Encontrar el número de envíos con más de 1000 unidades
SELECT COUNT(*)
FROM ventas
WHERE cantidad > 1000;

-- Ejercicio: Mostrar el máximo peso
SELECT MAX(peso)
FROM pieza;

-- Ejercicio: Mostrar el código de la pieza de máximo peso (comparar con ejercicios anteriores)
SELECT codpie
FROM pieza
WHERE peso = (SELECT MAX(peso) FROM pieza);

-- Ejercicio: Mostrar los códigos de proveedores que han hecho más de 3 envíos diferentes
SELECT codpro
FROM ventas
GROUP BY codpro
HAVING COUNT(*) > 3;

-- Ejemplo: Para cada proveedor, mostrar la cantidad de ventas realizadas y el máximo de unidades suministradas en una venta
SELECT codpro, COUNT(*), MAX(cantidad)
FROM ventas
GROUP BY codpro;

-- Ejercicio: Mostrar la media de las cantidades vendidas por cada código de pieza junto con su nombre
SELECT codpie, nompie, AVG(cantidad)
FROM ventas v JOIN pieza p ON v.codpie = p.codpie
GROUP BY codpie, nompie;

-- Ejercicio: Encontrar la cantidad media de ventas de la pieza `'P1'` realizadas por cada proveedor
SELECT codpro, AVG(cantidad)
FROM ventas
WHERE codpie = 'P1'
GROUP BY codpro;

-- Ejercicio: Encontrar la cantidad total de cada pieza enviada a cada proyecto
SELECT codpie, codpj, SUM(cantidad)
FROM ventas
GROUP BY codpie, codpj;

-- Ejemplo: Hallar la cantidad media de ventas realizadas por cada proveedor, indicando solo los códigos de proveedores que han hecho más de 3 ventas
SELECT codpro, AVG(cantidad)
FROM ventas
GROUP BY codpro
HAVING COUNT(*) > 3;

-- Ejemplo: Mostrar la media de unidades vendidas de la pieza `'P1'` realizadas por cada proveedor, indicando solo aquellos que han hecho entre 2 y 10 ventas
SELECT codpro, codpie, AVG(cantidad)
FROM ventas
WHERE codpie = 'P1'
GROUP BY codpro, codpie
HAVING COUNT(*) BETWEEN 2 AND 10;

-- Ejemplo: Encontrar los nombres de proyectos y la cantidad media de piezas que recibe por proveedor
SELECT v.codpro, v.codpj, j.nompj, AVG(v.cantidad)
FROM ventas v JOIN proyecto j ON v.codpj = j.codpj
GROUP BY v.codpj, j.nompj, v.codpro;

-- Ejemplo: Mostrar el proveedor que más ha vendido en total
SELECT codpro, SUM(cantidad)
FROM ventas
GROUP BY codpro
HAVING SUM(cantidad) = (
  SELECT MAX(SUM(V1.cantidad))
  FROM ventas V1
  GROUP BY V1.codpro
);

-- Ejercicio: Mostrar la pieza que más se ha vendido en total
SELECT codpie
FROM ventas
GROUP BY codpie
HAVING SUM(cantidad) = (
  SELECT MAX(SUM(V1.cantidad))
  FROM ventas V1
  GROUP BY V1.codpie
);

-- Ejemplo: Lista las fechas de las ventas en formato día, mes y año con 4 dígitos
SELECT TO_CHAR(fecha, 'DD-MM-YYYY')
FROM ventas;

-- Ejemplo: Encontrar las ventas realizadas entre el 1 de enero de 2002 y el 31 de diciembre de 2004
SELECT *
FROM ventas
WHERE fecha BETWEEN TO_DATE('01/01/2002', 'DD/MM/YYYY') AND TO_DATE('31/12/2004', 'DD/MM/YYYY');

-- Ejemplo: Mostrar las piezas que nunca fueron suministradas después del año 2001
SELECT DISTINCT codpie
FROM pieza
MINUS
SELECT DISTINCT codpie
FROM ventas
WHERE TO_NUMBER(TO_CHAR(fecha, 'YYYY')) > 2001;

-- Ejemplo: Agrupar los suministros de la tabla de ventas por años y sumar las cantidades totales anuales
SELECT TO_CHAR(fecha, 'YYYY'), SUM(cantidad)
FROM ventas
GROUP BY TO_CHAR(fecha, 'YYYY');

-- Ejercicio: Encontrar la cantidad media de piezas suministradas cada mes
SELECT TO_CHAR(fecha, 'MM-YYYY'), AVG(cantidad)
FROM ventas
GROUP BY TO_CHAR(fecha, 'MM-YYYY');

-- Ejemplo: Mostrar la información de todos los usuarios del sistema
SELECT *
FROM ALL_USERS;

-- Ejemplo: Consultar las vistas del catálogo relacionadas con índices
DESCRIBE DICTIONARY;
SELECT * FROM DICTIONARY
WHERE table_name LIKE '%INDEX%';

-- Ejercicio: Mostrar las tablas `ventas` a las que tienes acceso junto con el nombre del propietario y su número de identificación
SELECT table_name, owner, object_id
FROM ALL_TABLES
WHERE table_name = 'VENTAS';

-- Ejercicio: Mostrar todos tus objetos creados en el sistema
SELECT *
FROM USER_OBJECTS;

-- Ejercicio: Mostrar los códigos de proveedores que hayan superado las ventas totales realizadas por el proveedor `'S1'`
SELECT codpro
FROM proveedor
WHERE (SELECT SUM(cantidad) FROM ventas WHERE codpro = proveedor.codpro) >
      (SELECT SUM(cantidad) FROM ventas WHERE codpro = 'S1');

-- Ejercicio: Mostrar los mejores proveedores (los que tienen mayores cantidades totales)
SELECT codpro, SUM(cantidad) AS total
FROM ventas
GROUP BY codpro
ORDER BY total DESC;

-- Ejercicio: Mostrar los proveedores que venden piezas a todas las ciudades de los proyectos a los que suministra `'S3'`, sin incluirlo
SELECT codpro
FROM proveedor
WHERE codpro != 'S3'
AND NOT EXISTS (
  (SELECT DISTINCT ciudad FROM proyecto WHERE codpj IN (SELECT codpj FROM ventas WHERE codpro = 'S3'))
  MINUS
  (SELECT DISTINCT ciudad FROM proyecto WHERE codpj IN (SELECT codpj FROM ventas WHERE codpro = proveedor.codpro))
);

-- Ejercicio: Encontrar aquellos proveedores que hayan hecho al menos diez pedidos
SELECT codpro
FROM ventas
GROUP BY codpro
HAVING COUNT(*) >= 10;

-- Ejercicio: Encontrar aquellos proveedores que venden todas las piezas suministradas por `'S1'`
SELECT codpro
FROM proveedor
WHERE NOT EXISTS (
  (SELECT DISTINCT codpie FROM ventas WHERE codpro = 'S1')
  MINUS
  (SELECT DISTINCT codpie FROM ventas WHERE codpro = proveedor.codpro)
);

-- Ejercicio: Encontrar la cantidad total de piezas que ha vendido cada proveedor que cumple la condición de vender todas las piezas suministradas por `'S1'`
SELECT codpro, SUM(cantidad)
FROM ventas
WHERE codpro IN (
  SELECT codpro
  FROM proveedor
  WHERE NOT EXISTS (
    (SELECT DISTINCT codpie FROM ventas WHERE codpro = 'S1')
    MINUS
    (SELECT DISTINCT codpie FROM ventas WHERE codpro = proveedor.codpro)
  )
)
GROUP BY codpro;

-- Ejercicio: Encontrar qué proyectos están suministrados por todos los proveedores que suministran la pieza `'P3'`
SELECT codpj
FROM proyecto
WHERE NOT EXISTS (
  (SELECT codpro FROM ventas WHERE codpie = 'P3')
  MINUS
  (SELECT codpro FROM ventas WHERE codpj = proyecto.codpj)
);

-- Ejercicio: Encontrar la cantidad media de piezas suministradas a aquellos proveedores que venden la pieza `'P3'`
SELECT codpro, AVG(cantidad)
FROM ventas
WHERE codpro IN (SELECT codpro FROM ventas WHERE codpie = 'P3')
GROUP BY codpro;

-- Ejercicio: Mostrar los nombres de tus índices y sobre qué tablas están montados, indicando además su propietario
SELECT index_name, table_name, owner
FROM ALL_INDEXES
WHERE owner = USER;

-- Ejercicio: Implementar el comando `DESCRIBE` para tu tabla `ventas` a través de una consulta a las vistas del catálogo
SELECT column_name, data_type, data_length
FROM ALL_TAB_COLUMNS
WHERE table_name = 'VENTAS';

-- Ejercicio: Encontrar todos los proveedores que venden una pieza roja
SELECT codpro
FROM ventas
WHERE codpie IN (SELECT codpie FROM pieza WHERE color = 'Rojo');

-- Ejercicio: Encontrar todos los proveedores que venden todas las piezas rojas
SELECT codpro
FROM proveedor
WHERE NOT EXISTS (
  (SELECT codpie FROM pieza WHERE color = 'Rojo')
  MINUS
  (SELECT codpie FROM ventas WHERE codpro = proveedor.codpro)
);

-- Ejercicio: Encontrar todos los proveedores tales que todas las piezas que venden son rojas
SELECT codpro
FROM proveedor
WHERE NOT EXISTS (
  (SELECT codpie FROM ventas WHERE codpro = proveedor.codpro)
  MINUS
  (SELECT codpie FROM pieza WHERE color = 'Rojo')
);

-- Ejercicio: Encontrar el nombre de aquellos proveedores que venden más de una pieza roja
SELECT codpro
FROM ventas
WHERE codpie IN (SELECT codpie FROM pieza WHERE color = 'Rojo')
GROUP BY codpro
HAVING COUNT(DISTINCT codpie) > 1;

-- Ejercicio: Encontrar todos los proveedores que vendiendo todas las piezas rojas cumplen la condición de que todas sus ventas son de más de 10 unidades
SELECT codpro
FROM proveedor
WHERE NOT EXISTS (
  (SELECT codpie FROM pieza WHERE color = 'Rojo')
  MINUS
  (SELECT codpie FROM ventas WHERE codpro = proveedor.codpro AND cantidad > 10)
);

-- Ejercicio: Colocar el `status` igual a 1 a aquellos proveedores que solo suministran la pieza `'P1'`
UPDATE proveedor
SET status = 1
WHERE codpro IN (
  SELECT codpro
  FROM ventas
  GROUP BY codpro
  HAVING COUNT(DISTINCT codpie) = 1 AND MIN(codpie) = 'P1'
);

-- Ejercicio: Encontrar, de entre las piezas que no se han vendido en septiembre de 2009, las ciudades de aquellas que se han vendido en mayor cantidad durante agosto de ese mismo año
SELECT ciudad
FROM pieza
WHERE codpie IN (
  SELECT codpie
  FROM ventas
  WHERE TO_CHAR(fecha, 'MM-YYYY') = '08-2009'
  AND cantidad = (SELECT MAX(cantidad) FROM ventas WHERE TO_CHAR(fecha, 'MM-YYYY') = '08-2009')
)
AND codpie NOT IN (
  SELECT codpie
  FROM ventas
  WHERE TO_CHAR(fecha, 'MM-YYYY') = '09-2009'
);

-- Consultas sin operadores de agregación
SELECT *
FROM Encuentros;

-- Consultas sin operadores de agregación
SELECT nombreE AS equipo, nombreJ AS jugador
FROM Equipos JOIN Jugadores ON Equipos.codE = Jugadores.codE
ORDER BY equipo, jugador;

-- Consultas sin operadores de agregación
SELECT nombreJ
FROM Jugadores
WHERE codJ NOT IN (SELECT codJ FROM Alineaciones WHERE Faltas > 0);

-- Consultas sin operadores de agregación
SELECT nombreJ
FROM Jugadores
WHERE codE = (SELECT codE FROM Jugadores WHERE codJ = 'x')
AND codJ != 'x';

-- Consultas sin operadores de agregación
SELECT nombreJ, localidad
FROM Jugadores JOIN Equipos ON Jugadores.codE = Equipos.codE;

-- Consultas sin operadores de agregación
SELECT E1.nombreE AS equipo_local, E2.nombreE AS equipo_visitante
FROM Equipos E1, Equipos E2
WHERE E1.codE != E2.codE;

-- Consultas sin operadores de agregación
SELECT nombreE
FROM Equipos JOIN Encuentros ON Equipos.codE = Encuentros.ELocal
WHERE PLocal > PVisitante;

-- Consultas sin operadores de agregación
SELECT DISTINCT nombreE
FROM Equipos JOIN Encuentros ON Equipos.codE IN (Encuentros.ELocal, Encuentros.EVisitante)
WHERE (codE = ELocal AND PLocal > PVisitante) OR (codE = EVisitante AND PVisitante > PLocal);

-- Consultas sin operadores de agregación
SELECT nombreE
FROM Equipos
WHERE codE NOT IN (
  SELECT EVisitante
  FROM Encuentros
  WHERE PVisitante > PLocal
);

-- Consultas sin operadores de agregación
SELECT E1.nombreE AS equipo_local, E2.nombreE AS equipo_visitante
FROM Equipos E1, Equipos E2
WHERE E1.codE != E2.codE
AND (E1.codE, E2.codE) NOT IN (SELECT ELocal, EVisitante FROM Encuentros);

-- Consultas sin operadores de agregación
SELECT *
FROM Encuentros JOIN Equipos ON Encuentros.ELocal = Equipos.codE
WHERE Equipos.localidad = (SELECT localidad FROM Equipos WHERE codE = Encuentros.EVisitante);

-- Consultas con operadores de agregación
SELECT ELocal AS equipo, COUNT(*) AS encuentros_local
FROM Encuentros
GROUP BY ELocal;

-- Consultas con operadores de agregación
SELECT *
FROM Encuentros
WHERE ABS(PLocal - PVisitante) = (
  SELECT MAX(ABS(PLocal - PVisitante)) FROM Encuentros
);

-- Consultas con operadores de agregación
SELECT codJ
FROM Alineaciones
GROUP BY codJ
HAVING SUM(Faltas) <= 3;

-- Consultas con operadores de agregación
SELECT EVisitante AS equipo, MAX(PVisitante) AS puntos
FROM Encuentros
GROUP BY EVisitante;

-- Consultas con operadores de agregación
SELECT codE AS equipo, 
       SUM(CASE WHEN codE = ELocal AND PLocal > PVisitante THEN 1 ELSE 0 END) AS victorias_local,
       SUM(CASE WHEN codE = EVisitante AND PVisitante > PLocal THEN 1 ELSE 0 END) AS victorias_visitante
FROM Equipos LEFT JOIN Encuentros ON codE IN (ELocal, EVisitante)
GROUP BY codE;

-- Consultas con operadores de agregación
SELECT equipo, MAX(victorias_local + victorias_visitante) AS total_victorias
FROM (
  SELECT codE AS equipo, 
         SUM(CASE WHEN codE = ELocal AND PLocal > PVisitante THEN 1 ELSE 0 END) AS victorias_local,
         SUM(CASE WHEN codE = EVisitante AND PVisitante > PLocal THEN 1 ELSE 0 END) AS victorias_visitante
  FROM Equipos LEFT JOIN Encuentros ON codE IN (ELocal, EVisitante)
  GROUP BY codE
) victorias;

-- Consultas con operadores de agregación
SELECT codE AS equipo, AVG(PLocal) AS promedio_puntos
FROM Equipos JOIN Encuentros ON codE = ELocal
GROUP BY codE;

-- Consultas con operadores de agregación
SELECT codE AS equipo, SUM(PLocal + PVisitante) AS total_puntos
FROM Equipos JOIN Encuentros ON codE IN (ELocal, EVisitante)
GROUP BY codE
ORDER BY total_puntos DESC
LIMIT 1;
