-- PRACTICA VIDEOTECAS - SCRIPT FINAL
-- 1) LIMPIAR (si existiera)
DROP TABLE IF EXISTS prestamos CASCADE;
DROP TABLE IF EXISTS copias CASCADE;
DROP TABLE IF EXISTS direcciones CASCADE;
DROP TABLE IF EXISTS pelicula_generos CASCADE;
DROP TABLE IF EXISTS peliculas CASCADE;
DROP TABLE IF EXISTS generos CASCADE;
DROP TABLE IF EXISTS directores CASCADE;
DROP TABLE IF EXISTS socios CASCADE;
DROP TABLE IF EXISTS tmp_videoclub CASCADE;

-- 2) CREAR TABLA TEMPORAL (datos originales)
CREATE TABLE tmp_videoclub ( 
	id_copia int4 NULL,
	fecha_alquiler_texto date NULL,
	dni varchar(50) NULL,
	nombre varchar(50) NULL,
	apellido_1 varchar(50) NULL,
	apellido_2 varchar(50) NULL,
	email varchar(50) NULL,
	telefono varchar(50) NULL,
	codigo_postal varchar(5) NULL,
	fecha_nacimiento varchar(50) NULL,
	numero varchar(5) NULL,
	piso varchar(5) NULL,
	letra varchar NULL,
	calle varchar NULL,
	ext varchar(50) NULL,
	titulo varchar(80) NULL,
	genero varchar(50) NULL,
	sinopsis text NULL,
	director varchar(80) NULL,
	fecha_alquiler date NULL,
	fecha_devolucion date NULL
);

-- (Pega aquí tus INSERTs originales en el mismo orden que los tenías)
INSERT INTO tmp_videoclub (id_copia,fecha_alquiler_texto,dni,nombre,apellido_1,apellido_2,email,telefono,codigo_postal,fecha_nacimiento,numero,piso,letra,calle,ext,titulo,genero,sinopsis,director,fecha_alquiler,fecha_devolucion) VALUES
 (3,'2024-01-28','1124603H','Ivan','Santana','Medina','ivan.santana.medina@gmail.com','694804631','47007','2005-02-15','6','3','D','Francisco Pizarro','3D','El padrino','Drama','Don Vito Corleone...','Francis Ford Coppola','2024-01-28',NULL),
 (4,'2024-01-30','1396452F','Maria carmen','Crespo','Reyes','maria carmen.crespo.reyes@gmail.com','607425989','47005','2000-11-17','58','1','A','Francisco de Goya','1A','El padrino','Drama','Don Vito Corleone...','Francis Ford Coppola','2024-01-30','2024-01-31'),
 (4,'2024-02-01','6162443F','Rodrigo','Muñoz','Muñoz','rodrigo.muñoz.muñoz@gmail.com','607661550','47001','2006-10-23','51','1','A','Antonio Machado','1A','El padrino','Drama','Don Vito Corleone...','Francis Ford Coppola','2024-02-01',NULL),
 (5,'2024-01-10','3913881V','Maria pilar','Gallego','Moya','maria pilar.gallego.moya@gmail.com','611154361','47003','2015-03-22','86','3','B','Iglesia','3B','El padrino. Parte II','Drama','Continuación...','Francis Ford Coppola','2024-01-10',NULL),
 (6,'2024-01-04','8568516G','Carla','Rojas','Pastor','carla.rojas.pastor@gmail.com','613713642','47008','1990-10-12','65','3','D','Hernán Cortés','3D','El padrino. Parte II','Drama','Continuación...','Francis Ford Coppola','2024-01-04',NULL),
 (7,'2024-01-13','7402615L','Eva','Hidalgo','Cortes','eva.hidalgo.cortes@gmail.com','666238181','47003','2010-09-02','57','2','A','Fuente','2A','El padrino. Parte II','Drama','Continuación...','Francis Ford Coppola','2024-01-13',NULL),
 (8,'2024-01-24','8344064D','Lidia','Calvo','Iglesias','lidia.calvo.iglesias@gmail.com','641396802','47002','1998-03-09','99','1','Der.','Clara Campoamor','1Der.','La lista de Schindler','Drama','Oskar Schindler...','Steven Spielberg','2024-01-24','2024-01-25'),
 (63,'2024-01-24','6298662C','Angela','Lopez','Rubio','angela.lopez.rubio@gmail.com','628535856','47001','1992-06-26','37','3','Der.','Real','3Der.','Taylor Swift: Gira de estadios Reputation','Musical','Taylor Swift...','Paul Dugdale','2024-01-24','2024-01-25'),
 (8,'2024-01-27','6298662C','Angela','Lopez','Rubio','angela.lopez.rubio@gmail.com','628535856','47001','1992-06-26','37','3','Der.','Real','3Der.','La lista de Schindler','Drama','Oskar Schindler...','Steven Spielberg','2024-01-27','2024-01-28'),
 (8,'2024-02-02','2237186E','Eduardo','Alonso','Castro','eduardo.alonso.castro@gmail.com','684839436','47007','1999-07-25','12','1','D','Reina Sofía','1D','La lista de Schindler','Drama','Oskar Schindler...','Steven Spielberg','2024-02-02',NULL),
 (9,'2024-01-30','8568516G','Carla','Rojas','Pastor','carla.rojas.pastor@gmail.com','613713642','47008','1990-10-12','65','3','D','Hernán Cortés','3D','La lista de Schindler','Drama','Oskar Schindler...','Steven Spielberg','2024-01-30','2024-01-31'),
 (9,'2024-02-01','6152776T','Margarita','Nuñez','Fuentes','margarita.nuñez.fuentes@gmail.com','614215413','47007','1998-03-02','62','2','Izq.','Bartolomé Esteban Murillo','2Izq.','La lista de Schindler','Drama','Oskar Schindler...','Steven Spielberg','2024-02-01',NULL),
 (10,'2024-01-11','6098616M','Javier','Dominguez','Lozano','javier.dominguez.lozano@gmail.com','616805343','47008','2010-11-03','42','2','Der.','María Zambrano','2Der.','La lista de Schindler','Drama','Oskar Schindler...','Steven Spielberg','2024-01-11',NULL),
 (11,'2024-01-14','8344064D','Lidia','Calvo','Iglesias','lidia.calvo.iglesias@gmail.com','641396802','47002','1998-03-09','99','1','Der.','Clara Campoamor','1Der.','La lista de Schindler','Drama','Oskar Schindler...','Steven Spielberg','2024-01-14',NULL);

COMMIT;

-- 3) Crear tablas normalizadas en public
CREATE TABLE directores (
  director_id SERIAL PRIMARY KEY,
  nombre VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE generos (
  genero_id SERIAL PRIMARY KEY,
  nombre VARCHAR(50) UNIQUE NOT NULL
);

CREATE TABLE peliculas (
  pelicula_id SERIAL PRIMARY KEY,
  titulo VARCHAR(200) NOT NULL,
  sinopsis TEXT,
  director_id INT REFERENCES directores(director_id)
);

CREATE TABLE pelicula_generos (
  pelicula_id INT REFERENCES peliculas(pelicula_id),
  genero_id INT REFERENCES generos(genero_id),
  PRIMARY KEY (pelicula_id, genero_id)
);

CREATE TABLE socios (
  socio_id SERIAL PRIMARY KEY,
  dni VARCHAR(50) UNIQUE NOT NULL,
  nombre VARCHAR(100),
  apellido_1 VARCHAR(100),
  apellido_2 VARCHAR(100),
  email VARCHAR(150),
  telefono VARCHAR(50),
  fecha_nacimiento DATE
);

CREATE TABLE direcciones (
  direccion_id SERIAL PRIMARY KEY,
  socio_id INT REFERENCES socios(socio_id),
  codigo_postal VARCHAR(10),
  calle VARCHAR(200),
  numero VARCHAR(20),
  piso VARCHAR(20),
  letra VARCHAR(10),
  ext VARCHAR(50)
);

CREATE TABLE copias (
  copia_id INT PRIMARY KEY,
  pelicula_id INT REFERENCES peliculas(pelicula_id)
);

CREATE TABLE prestamos (
  prestamo_id SERIAL PRIMARY KEY,
  copia_id INT REFERENCES copias(copia_id),
  socio_id INT REFERENCES socios(socio_id),
  fecha_alquiler DATE,
  fecha_devolucion DATE
);

COMMIT;

-- 4) Volcado de datos (orden lógico)
INSERT INTO directores (nombre)
SELECT DISTINCT trim(director) FROM tmp_videoclub WHERE director IS NOT NULL
ON CONFLICT (nombre) DO NOTHING;

INSERT INTO generos (nombre)
SELECT DISTINCT trim(genero) FROM tmp_videoclub WHERE genero IS NOT NULL
ON CONFLICT (nombre) DO NOTHING;

INSERT INTO peliculas (titulo, sinopsis, director_id)
SELECT DISTINCT trim(tmp.titulo), tmp.sinopsis,
  (SELECT director_id FROM directores d WHERE trim(d.nombre)=trim(tmp.director) LIMIT 1)
FROM tmp_videoclub tmp
WHERE tmp.titulo IS NOT NULL
ON CONFLICT DO NOTHING;

INSERT INTO pelicula_generos (pelicula_id, genero_id)
SELECT DISTINCT p.pelicula_id, g.genero_id
FROM tmp_videoclub tmp
JOIN peliculas p ON TRIM(LOWER(p.titulo)) = TRIM(LOWER(tmp.titulo))
JOIN generos g ON TRIM(LOWER(g.nombre)) = TRIM(LOWER(tmp.genero))
WHERE tmp.genero IS NOT NULL
ON CONFLICT DO NOTHING;

INSERT INTO socios (dni, nombre, apellido_1, apellido_2, email, telefono, fecha_nacimiento)
SELECT DISTINCT tmp.dni, INITCAP(trim(tmp.nombre)), INITCAP(trim(tmp.apellido_1)), INITCAP(trim(tmp.apellido_2)),
       trim(tmp.email), trim(tmp.telefono),
       CASE WHEN tmp.fecha_nacimiento ~ '^[0-9]{4}-[0-9]{2}-[0-9]{2}$' THEN tmp.fecha_nacimiento::date ELSE NULL END
FROM tmp_videoclub tmp
WHERE tmp.dni IS NOT NULL
ON CONFLICT (dni) DO NOTHING;

INSERT INTO direcciones (socio_id, calle, numero, piso, letra, codigo_postal, ext)
SELECT DISTINCT s.socio_id, INITCAP(trim(tmp.calle)), trim(tmp.numero), trim(tmp.piso), trim(tmp.letra), trim(tmp.codigo_postal), trim(tmp.ext)
FROM tmp_videoclub tmp
JOIN socios s ON s.dni = trim(tmp.dni)
WHERE tmp.calle IS NOT NULL
ON CONFLICT DO NOTHING;

INSERT INTO copias (copia_id, pelicula_id)
SELECT DISTINCT tmp.id_copia::int, p.pelicula_id
FROM tmp_videoclub tmp
JOIN peliculas p ON TRIM(LOWER(p.titulo)) = TRIM(LOWER(tmp.titulo))
WHERE tmp.id_copia IS NOT NULL
ON CONFLICT (copia_id) DO NOTHING;

INSERT INTO prestamos (copia_id, socio_id, fecha_alquiler, fecha_devolucion)
SELECT tmp.id_copia::int, s.socio_id, tmp.fecha_alquiler::date, tmp.fecha_devolucion::date
FROM tmp_videoclub tmp
JOIN socios s ON s.dni = trim(tmp.dni)
WHERE tmp.id_copia IS NOT NULL
ON CONFLICT DO NOTHING;

COMMIT;

-- 5) Consultas de verificación (útiles para entregar)
-- Número total de socios
SELECT COUNT(*) AS total_socios FROM socios;

-- Películas y su director
SELECT p.titulo, d.nombre AS director
FROM peliculas p JOIN directores d ON p.director_id = d.director_id ORDER BY p.titulo;

-- Género de cada película
SELECT p.titulo, g.nombre AS genero
FROM peliculas p
JOIN pelicula_generos pg ON p.pelicula_id = pg.pelicula_id
JOIN generos g ON g.genero_id = pg.genero_id
ORDER BY p.titulo;

-- Últimos préstamos
SELECT pr.prestamo_id, s.nombre || ' ' || s.apellido_1 AS socio, p.titulo, pr.fecha_alquiler, pr.fecha_devolucion
FROM prestamos pr
JOIN socios s ON pr.socio_id = s.socio_id
JOIN copias c ON pr.copia_id = c.copia_id
JOIN peliculas p ON c.pelicula_id = p.pelicula_id
ORDER BY pr.fecha_alquiler DESC;

-- Copias por película
SELECT p.titulo, COUNT(c.copia_id) AS total_copias
FROM peliculas p LEFT JOIN copias c ON p.pelicula_id = c.pelicula_id
GROUP BY p.titulo ORDER BY total_copias DESC;
