-- Capítulo 2: Mantenimiento de una base de datos
-- Extracted from ApuntesFBD.md


-- Inserción de datos — syntax, not runnable
-- INSERT INTO nombre_tabla [(columna1, columna2, ...)]
-- VALUES (valor1, valor2, ...);
--
-- -- Insertar datos a partir de otra tabla
-- INSERT INTO nombre_tabla [(columna1, columna2, ...)]
-- SELECT columna1, columna2, ...
-- FROM otra_tabla;
--
-- -- Ejemplo
-- INSERT INTO prueba2 VALUES ('aa', 1); -- 'aa' en la primera columna, 1 en la segunda

-- Modificación de datos — syntax, not runnable
-- UPDATE nombre_tabla
-- SET nombre_atributo = 'nuevo_valor'
--     [, nombre_atributo2 = 'nuevo_valor2', ...]
-- [WHERE <condición>];

-- Ejemplo de actualización de datos
UPDATE plantilla
SET estadocivil = 'divorciado'
WHERE nombre = 'Juan';

-- Borrado de tuplas — syntax, not runnable
-- DELETE [FROM] nombre_tabla [WHERE <condicion>];

-- Borrado de tuplas
DELETE FROM prueba2;

-- Borrado de tuplas
DELETE FROM plantilla;

-- Borrado de tuplas
DELETE FROM serjefe;

-- Particularidades del tipo de dato DATE
UPDATE plantilla
SET fechaalta = fechaalta + 1
WHERE nombre = 'Juan';

-- Introducción de fechas con TO_DATE
INSERT INTO plantilla
VALUES ('11223355', 'Miguel', 'casado', TO_DATE('22/10/2005', 'dd/mm/yyyy'), null);

-- Inserción de tuplas en las tablas de ejemplo
SELECT * FROM medina.ventas;

-- Inserción de tuplas en las tablas de ejemplo
INSERT INTO ventas
SELECT * FROM medina.ventas;

-- Inserción de equipos
INSERT INTO Equipos VALUES ('E1', 'Tigres');
INSERT INTO Equipos VALUES ('E2', 'Leones');
INSERT INTO Equipos VALUES ('E3', 'Águilas');
INSERT INTO Equipos VALUES ('E4', 'Osos');

-- Inserción de jugadores (5 por equipo)
-- Jugadores del equipo E1
INSERT INTO Jugadores VALUES ('J1', 'Carlos Ruiz', 'E1');
INSERT INTO Jugadores VALUES ('J2', 'Luis Pérez', 'E1');
INSERT INTO Jugadores VALUES ('J3', 'Miguel Soto', 'E1');
INSERT INTO Jugadores VALUES ('J4', 'David Gil', 'E1');
INSERT INTO Jugadores VALUES ('J5', 'Sergio Lara', 'E1');

-- Jugadores del equipo E2
INSERT INTO Jugadores VALUES ('J6', 'Juan López', 'E2');
INSERT INTO Jugadores VALUES ('J7', 'Pedro Díaz', 'E2');
INSERT INTO Jugadores VALUES ('J8', 'Raúl Torres', 'E2');
INSERT INTO Jugadores VALUES ('J9', 'Iván Gómez', 'E2');
INSERT INTO Jugadores VALUES ('J10', 'Mario Cano', 'E2');

-- Jugadores del equipo E3
INSERT INTO Jugadores VALUES ('J11', 'Adrián Vera', 'E3');
INSERT INTO Jugadores VALUES ('J12', 'Rubén Ríos', 'E3');
INSERT INTO Jugadores VALUES ('J13', 'Óscar León', 'E3');
INSERT INTO Jugadores VALUES ('J14', 'Pablo Mora', 'E3');
INSERT INTO Jugadores VALUES ('J15', 'Tomás Vidal', 'E3');

-- Jugadores del equipo E4
INSERT INTO Jugadores VALUES ('J16', 'Álvaro Peña', 'E4');
INSERT INTO Jugadores VALUES ('J17', 'Jorge Soler', 'E4');
INSERT INTO Jugadores VALUES ('J18', 'Hugo Marín', 'E4');
INSERT INTO Jugadores VALUES ('J19', 'Samuel Cruz', 'E4');
INSERT INTO Jugadores VALUES ('J20', 'Víctor Rey', 'E4');

-- Inserción de encuentros (10 en total, liga no terminada)
-- Formato: (ID, EquipoLocal, EquipoVisitante, PuntosLocal, PuntosVisitante, Fecha)
INSERT INTO Encuentros VALUES (1, 'E1', 'E2', 80, 70, TO_DATE('01/03/2024', 'DD/MM/YYYY'));
INSERT INTO Encuentros VALUES (2, 'E3', 'E4', 65, 75, TO_DATE('02/03/2024', 'DD/MM/YYYY'));
INSERT INTO Encuentros VALUES (3, 'E1', 'E3', 90, 60, TO_DATE('05/03/2024', 'DD/MM/YYYY'));
INSERT INTO Encuentros VALUES (4, 'E2', 'E4', 68, 85, TO_DATE('06/03/2024', 'DD/MM/YYYY'));
INSERT INTO Encuentros VALUES (5, 'E1', 'E4', 78, 70, TO_DATE('09/03/2024', 'DD/MM/YYYY'));
INSERT INTO Encuentros VALUES (6, 'E2', 'E3', 72, 80, TO_DATE('10/03/2024', 'DD/MM/YYYY'));
INSERT INTO Encuentros VALUES (7, 'E4', 'E1', 65, 82, TO_DATE('13/03/2024', 'DD/MM/YYYY'));
INSERT INTO Encuentros VALUES (8, 'E3', 'E2', 77, 69, TO_DATE('14/03/2024', 'DD/MM/YYYY'));
INSERT INTO Encuentros VALUES (9, 'E4', 'E2', 88, 60, TO_DATE('17/03/2024', 'DD/MM/YYYY'));
INSERT INTO Encuentros VALUES (10, 'E1', 'E3', 85, 55, TO_DATE('18/03/2024', 'DD/MM/YYYY'));

-- Inserción de faltas (ejemplo para algunos encuentros y jugadores)
-- Formato: (IDFalta, IDEncuentro, IDJugador, Minuto, TipoFalta)
INSERT INTO Faltas VALUES (1, 1, 'J1', 12, 'Personal');
INSERT INTO Faltas VALUES (2, 1, 'J6', 15, 'Personal');
INSERT INTO Faltas VALUES (3, 2, 'J11', 8, 'Técnica');
INSERT INTO Faltas VALUES (4, 3, 'J3', 20, 'Personal');
INSERT INTO Faltas VALUES (5, 4, 'J17', 30, 'Antideportiva');
