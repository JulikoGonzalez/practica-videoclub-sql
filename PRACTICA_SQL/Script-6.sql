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
  titulo VARCHAR(100) NOT NULL,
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
  nombre VARCHAR(50),
  apellido_1 VARCHAR(50),
  apellido_2 VARCHAR(50),
  email VARCHAR(100),
  telefono VARCHAR(20),
  fecha_nacimiento DATE
);
CREATE TABLE direcciones (
  direccion_id SERIAL PRIMARY KEY,
  socio_id INT REFERENCES socios(socio_id),
  codigo_postal VARCHAR(10),
  calle VARCHAR(100),
  numero VARCHAR(10),
  piso VARCHAR(10),
  letra VARCHAR(5),
  ext VARCHAR(20)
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
SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'public'
ORDER BY table_name;
INSERT INTO directores (nombre)
SELECT DISTINCT director
FROM tmp_videoclub
WHERE director IS NOT NULL
ON CONFLICT (nombre) DO NOTHING;
SELECT * FROM directores;
-- Insertar géneros únicos desde tmp_videoclub
INSERT INTO generos (nombre)
SELECT DISTINCT genero
FROM tmp_videoclub
WHERE genero IS NOT NULL
ON CONFLICT (nombre) DO NOTHING;

-- Comprobar
SELECT * FROM generos ORDER BY genero_id;
SELECT table_name 
FROM information_schema.tables 
WHERE table_schema = 'public';
SELECT DISTINCT genero FROM tmp_videoclub;
INSERT INTO generos (nombre)
SELECT DISTINCT genero
FROM tmp_videoclub
WHERE genero IS NOT NULL
ON CONFLICT (nombre) DO NOTHING;

SELECT * FROM generos;
-- Forzamos que inserte en la tabla public.generos
INSERT INTO public.generos (nombre)
SELECT DISTINCT genero
FROM public.tmp_videoclub
WHERE genero IS NOT NULL
ON CONFLICT (nombre) DO NOTHING;

-- Verificamos el resultado
SELECT * FROM public.generos ORDER BY genero_id;
SHOW search_path;
SELECT column_name, data_type
FROM information_schema.columns
WHERE table_name = 'generos';
SELECT count(*) AS total_generos FROM public.generos;
SELECT * FROM public.generos ORDER BY genero_id;
INSERT INTO public.generos (nombre) VALUES ('GENERO_PRUEBA_123');
SELECT count(*) AS total_generos_despues FROM public.generos;
SELECT * FROM public.generos ORDER BY genero_id;
SELECT 
  '"' || COALESCE(genero,'(NULL)') || '"' AS genero_entre_comillas,
  length(genero) AS longitud_caracteres,
  octet_length(genero) AS longitud_bytes,
  encode(convert_to(genero::text,'UTF8'),'hex') AS hex_bytes
FROM (
  SELECT DISTINCT genero FROM tmp_videoclub
) t
ORDER BY genero_entre_comillas;
-- Inserción forzada con trim() y RETURNING para ver qué se inserta
INSERT INTO public.generos (nombre)
SELECT DISTINCT trim(genero)::varchar
FROM public.tmp_videoclub
WHERE genero IS NOT NULL
ON CONFLICT (nombre) DO NOTHING
RETURNING genero_id, nombre;
COMMIT;
SELECT count(*) AS total_generos FROM public.generos;
SELECT * FROM public.generos ORDER BY genero_id;
BEGIN;
INSERT INTO public.generos (nombre)
SELECT DISTINCT trim(genero)::varchar
FROM public.tmp_videoclub
WHERE genero IS NOT NULL
ON CONFLICT (nombre) DO NOTHING
RETURNING genero_id, nombre;
COMMIT;
-- Inserción forzada con trim() y RETURNING para ver qué se inserta
INSERT INTO public.generos (nombre)
SELECT DISTINCT trim(genero)::varchar
FROM public.tmp_videoclub
WHERE genero IS NOT NULL
ON CONFLICT (nombre) DO NOTHING
RETURNING genero_id, nombre;
COMMIT;
SELECT count(*) AS total_generos FROM public.generos;
SELECT * FROM public.generos ORDER BY genero_id;
SHOW search_path;
SELECT current_schema() AS esquema_actual, session_user, current_user;
BEGIN;
INSERT INTO public.generos (nombre)
SELECT DISTINCT trim(genero)::varchar
FROM public.tmp_videoclub
WHERE genero IS NOT NULL
ON CONFLICT (nombre) DO NOTHING
RETURNING genero_id, nombre;
COMMIT;
-- Insertar películas con referencia al director
INSERT INTO peliculas (titulo, sinopsis, director_id)
SELECT DISTINCT
    tmp.titulo,
    tmp.sinopsis,
    d.director_id
FROM tmp_videoclub tmp
JOIN directores d ON d.nombre = tmp.director
WHERE tmp.titulo IS NOT NULL
ON CONFLICT (titulo) DO NOTHING;

-- Comprobar
SELECT * FROM peliculas ORDER BY pelicula_id;
-- Insertar películas con referencia al director
INSERT INTO peliculas (titulo, sinopsis, director_id)
SELECT DISTINCT
    tmp.titulo,
    tmp.sinopsis,
    d.director_id
FROM tmp_videoclub tmp
JOIN directores d ON d.nombre = tmp.director
WHERE tmp.titulo IS NOT NULL
ON CONFLICT (titulo) DO NOTHING;

-- Comprobar
SELECT * FROM peliculas ORDER BY pelicula_id;
SELECT current_database() AS bd, current_schema() AS esquema_actual, session_user, current_user, pg_backend_pid() AS pid;
SHOW search_path;
SELECT count(*) AS filas_tmp FROM tmp_videoclub;
SELECT count(*) AS filas_peliculas FROM peliculas;
INSERT INTO peliculas (titulo, sinopsis, director_id)
SELECT DISTINCT tmp.titulo, tmp.sinopsis, d.director_id
FROM tmp_videoclub tmp
JOIN directores d ON d.nombre = tmp.director
WHERE tmp.titulo IS NOT NULL
ON CONFLICT DO NOTHING
RETURNING pelicula_id, titulo;
COMMIT;
SELECT count(*) AS filas_peliculas_despues FROM peliculas;
SELECT * FROM peliculas ORDER BY pelicula_id;
-- Asociar películas con sus géneros
INSERT INTO pelicula_generos (pelicula_id, genero_id)
SELECT DISTINCT
    p.pelicula_id,
    g.genero_id
FROM tmp_videoclub tmp
JOIN peliculas p ON p.titulo = tmp.titulo
JOIN generos g ON g.nombre = tmp.genero
WHERE tmp.genero IS NOT NULL
ON CONFLICT DO NOTHING;

-- Comprobar
SELECT * FROM pelicula_generos ORDER BY pelicula_id;
SELECT * FROM peliculas;
SELECT * FROM generos;
SELECT DISTINCT titulo FROM tmp_videoclub ORDER BY titulo;
SELECT DISTINCT nombre FROM peliculas ORDER BY nombre;
SELECT DISTINCT genero FROM tmp_videoclub ORDER BY genero;
SELECT DISTINCT nombre FROM generos ORDER BY nombre;
-- Asociación forzada de películas con géneros, limpiando texto
INSERT INTO pelicula_generos (pelicula_id, genero_id)
SELECT DISTINCT
    p.pelicula_id,
    g.genero_id
FROM tmp_videoclub tmp
JOIN peliculas p ON TRIM(LOWER(p.titulo)) = TRIM(LOWER(tmp.titulo))
JOIN generos g ON TRIM(LOWER(g.nombre)) = TRIM(LOWER(tmp.genero))
WHERE tmp.genero IS NOT NULL
ON CONFLICT DO NOTHING
RETURNING *;
SELECT * FROM pelicula_generos ORDER BY pelicula_id;
-- Insertar socios (clientes)
INSERT INTO socios (dni, nombre, apellido_1, apellido_2, email, telefono, fecha_nacimiento)
SELECT DISTINCT
    tmp.dni,
    INITCAP(tmp.nombre),
    INITCAP(tmp.apellido_1),
    INITCAP(tmp.apellido_2),
    tmp.email,
    tmp.telefono,
    tmp.fecha_nacimiento::date
FROM tmp_videoclub tmp
WHERE tmp.dni IS NOT NULL
ON CONFLICT (dni) DO NOTHING
RETURNING socio_id, nombre, apellido_1, apellido_2;
-- Insertar direcciones de los socios
INSERT INTO direcciones (socio_id, calle, numero, piso, letra, codigo_postal)
SELECT DISTINCT
    s.socio_id,
    INITCAP(tmp.calle),
    tmp.numero,
    tmp.piso,
    tmp.letra,
    tmp.codigo_postal
FROM tmp_videoclub tmp
JOIN socios s ON s.dni = tmp.dni
WHERE tmp.calle IS NOT NULL
ON CONFLICT DO NOTHING
RETURNING *;
-- Insertar copias de películas
INSERT INTO copias (pelicula_id)
SELECT DISTINCT
    p.pelicula_id
FROM tmp_videoclub tmp
JOIN peliculas p ON TRIM(LOWER(p.titulo)) = TRIM(LOWER(tmp.titulo))
WHERE tmp.id_copia IS NOT NULL
ON CONFLICT DO NOTHING
RETURNING *;
-- Insertar copias usando id_copia del tmp_videoclub como clave primaria
INSERT INTO copias (copia_id, pelicula_id)
SELECT DISTINCT
  tmp.id_copia::int AS copia_id,
  p.pelicula_id
FROM tmp_videoclub tmp
JOIN peliculas p ON TRIM(LOWER(p.titulo)) = TRIM(LOWER(tmp.titulo))
WHERE tmp.id_copia IS NOT NULL
ON CONFLICT (copia_id) DO NOTHING
RETURNING copia_id, pelicula_id;
SELECT count(*) AS total_copias FROM copias;
SELECT * FROM copias ORDER BY copia_id LIMIT 20;
-- Insertar préstamos (alquileres)
INSERT INTO prestamos (copia_id, socio_id, fecha_alquiler, fecha_devolucion)
SELECT
    tmp.id_copia::int,
    s.socio_id,
    tmp.fecha_alquiler::date,
    tmp.fecha_devolucion::date
FROM tmp_videoclub tmp
JOIN socios s ON s.dni = tmp.dni
WHERE tmp.id_copia IS NOT NULL
ON CONFLICT DO NOTHING
RETURNING *;
-- 1️⃣ Número total de socios registrados
SELECT COUNT(*) AS total_socios FROM socios;

-- 2️⃣ Películas disponibles y su director
SELECT p.titulo, d.nombre AS director
FROM peliculas p
JOIN directores d ON p.director_id = d.director_id
ORDER BY p.titulo;

-- 3️⃣ Género de cada película
SELECT p.titulo, g.nombre AS genero
FROM peliculas p
JOIN pelicula_generos pg ON p.pelicula_id = pg.pelicula_id
JOIN generos g ON g.genero_id = pg.genero_id
ORDER BY p.titulo;

-- 4️⃣ Últimos préstamos realizados (con socio y película)
SELECT pr.prestamo_id, s.nombre AS socio, p.titulo AS pelicula, pr.fecha_alquiler, pr.fecha_devolucion
FROM prestamos pr
JOIN socios s ON pr.socio_id = s.socio_id
JOIN copias c ON pr.copia_id = c.copia_id
JOIN peliculas p ON c.pelicula_id = p.pelicula_id
ORDER BY pr.fecha_alquiler DESC;

-- 5️⃣ Número de copias por película
SELECT p.titulo, COUNT(c.copia_id) AS total_copias
FROM peliculas p
LEFT JOIN copias c ON p.pelicula_id = c.pelicula_id
GROUP BY p.titulo
ORDER BY total_copias DESC;
