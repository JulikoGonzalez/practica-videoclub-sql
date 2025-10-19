-- ========================================
-- CREAR ESQUEMA Y TABLAS NORMALIZADAS
-- ========================================

-- Crear un esquema (una “carpeta” de tablas)
CREATE SCHEMA IF NOT EXISTS videoclub;

-- Decirle a PostgreSQL que use este esquema por defecto
SET search_path = videoclub, public;

-- 1) Tabla de directores
CREATE TABLE IF NOT EXISTS directores (
  director_id SERIAL PRIMARY KEY,
  nombre VARCHAR(100) UNIQUE NOT NULL
);

-- 2) Tabla de géneros
CREATE TABLE IF NOT EXISTS generos (
  genero_id SERIAL PRIMARY KEY,
  nombre VARCHAR(50) UNIQUE NOT NULL
);

-- 3) Tabla de películas
CREATE TABLE IF NOT EXISTS peliculas (
  pelicula_id SERIAL PRIMARY KEY,
  titulo VARCHAR(100) NOT NULL,
  sinopsis TEXT,
  director_id INT REFERENCES directores(director_id)
);

-- 4) Tabla que une películas y géneros (relación N-N)
CREATE TABLE IF NOT EXISTS pelicula_generos (
  pelicula_id INT REFERENCES peliculas(pelicula_id),
  genero_id INT REFERENCES generos(genero_id),
  PRIMARY KEY (pelicula_id, genero_id)
);

-- 5) Tabla de socios
CREATE TABLE IF NOT EXISTS socios (
  socio_id SERIAL PRIMARY KEY,
  dni VARCHAR(50) UNIQUE NOT NULL,
  nombre VARCHAR(50),
  apellido_1 VARCHAR(50),
  apellido_2 VARCHAR(50),
  email VARCHAR(100),
  telefono VARCHAR(20),
  fecha_nacimiento DATE
);

-- 6) Tabla de direcciones
CREATE TABLE IF NOT EXISTS direcciones (
  direccion_id SERIAL PRIMARY KEY,
  socio_id INT REFERENCES socios(socio_id),
  codigo_postal VARCHAR(10),
  calle VARCHAR(100),
  numero VARCHAR(10),
  piso VARCHAR(10),
  letra VARCHAR(5),
  ext VARCHAR(20)
);

-- 7) Tabla de copias de películas
CREATE TABLE IF NOT EXISTS copias (
  copia_id INT PRIMARY KEY,
  pelicula_id INT REFERENCES peliculas(pelicula_id)
);

-- 8) Tabla de préstamos
CREATE TABLE IF NOT EXISTS prestamos (
  prestamo_id SERIAL PRIMARY KEY,
  copia_id INT REFERENCES copias(copia_id),
  socio_id INT REFERENCES socios(socio_id),
  fecha_alquiler DATE,
  fecha_devolucion DATE
);

