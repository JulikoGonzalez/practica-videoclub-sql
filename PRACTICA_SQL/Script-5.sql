-- DIRECTORES
CREATE TABLE directores (
  director_id SERIAL PRIMARY KEY,
  nombre VARCHAR(100) UNIQUE NOT NULL
);

-- GÉNEROS
CREATE TABLE generos (
  genero_id SERIAL PRIMARY KEY,
  nombre VARCHAR(50) UNIQUE NOT NULL
);

-- PELÍCULAS
CREATE TABLE peliculas (
  pelicula_id SERIAL PRIMARY KEY,
  titulo VARCHAR(100) NOT NULL,
  sinopsis TEXT,
  director_id INT REFERENCES directores(director_id)
);

-- RELACIÓN PELÍCULA - GÉNERO
CREATE TABLE pelicula_generos (
  pelicula_id INT REFERENCES peliculas(pelicula_id),
  genero_id INT REFERENCES generos(genero_id),
  PRIMARY KEY (pelicula_id, genero_id)
);

-- SOCIOS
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

-- DIRECCIONES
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

-- COPIAS
CREATE TABLE copias (
  copia_id INT PRIMARY KEY,
  pelicula_id INT REFERENCES peliculas(pelicula_id)
);

-- PRÉSTAMOS
CREATE TABLE prestamos (
  prestamo_id SERIAL PRIMARY KEY,
  copia_id INT REFERENCES copias(copia_id),
  socio_id INT REFERENCES socios(socio_id),
  fecha_alquiler DATE,
  fecha_devolucion DATE
);
