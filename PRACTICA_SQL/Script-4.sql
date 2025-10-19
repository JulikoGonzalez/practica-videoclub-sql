-- Limpieza total por si quedó algo roto
DROP SCHEMA IF EXISTS videoclub CASCADE;
CREATE SCHEMA videoclub;

-- 1) Directores
CREATE TABLE videoclub.directores (
  director_id SERIAL PRIMARY KEY,
  nombre VARCHAR(100) UNIQUE NOT NULL
);

-- 2) Géneros
CREATE TABLE videoclub.generos (
  genero_id SERIAL PRIMARY KEY,
  nombre VARCHAR(50) UNIQUE NOT NULL
);

-- 3) Películas
CREATE TABLE videoclub.peliculas (
  pelicula_id SERIAL PRIMARY KEY,
  titulo VARCHAR(100) NOT NULL,
  sinopsis TEXT,
  director_id INT REFERENCES videoclub.directores(director_id)
);

-- 4) Relación Película-Género
CREATE TABLE videoclub.pelicula_generos (
  pelicula_id INT REFERENCES videoclub.peliculas(pelicula_id),
  genero_id INT REFERENCES videoclub.generos(genero_id),
  PRIMARY KEY (pelicula_id, genero_id)
);

-- 5) Socios
CREATE TABLE videoclub.socios (
  socio_id SERIAL PRIMARY KEY,
  dni VARCHAR(50) UNIQUE NOT NULL,
  nombre VARCHAR(50),
  apellido_1 VARCHAR(50),
  apellido_2 VARCHAR(50),
  email VARCHAR(100),
  telefono VARCHAR(20),
  fecha_nacimiento DATE
);

-- 6) Direcciones
CREATE TABLE videoclub.direcciones (
  direccion_id SERIAL PRIMARY KEY,
  socio_id INT REFERENCES videoclub.socios(socio_id),
  codigo_postal VARCHAR(10),
  calle VARCHAR(100),
  numero VARCHAR(10),
  piso VARCHAR(10),
  letra VARCHAR(5),
  ext VARCHAR(20)
);

-- 7) Copias
CREATE TABLE videoclub.copias (
  copia_id INT PRIMARY KEY,
  pelicula_id INT REFERENCES videoclub.peliculas(pelicula_id)
);
