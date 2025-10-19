CREATE TABLE videoclub.directores (
  director_id SERIAL PRIMARY KEY,
  nombre VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE videoclub.generos (
  genero_id SERIAL PRIMARY KEY,
  nombre VARCHAR(50) UNIQUE NOT NULL
);

CREATE TABLE videoclub.peliculas (
  pelicula_id SERIAL PRIMARY KEY,
  titulo VARCHAR(100) NOT NULL,
  sinopsis TEXT,
  director_id INT REFERENCES videoclub.directores(director_id)
);

CREATE TABLE videoclub.pelicula_generos (
  pelicula_id INT REFERENCES videoclub.peliculas(pelicula_id),
  genero_id INT REFERENCES videoclub.generos(genero_id),
  PRIMARY KEY (pelicula_id, genero_id)
);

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

CREATE TABLE videoclub.copias (
  copia_id INT PRIMARY KEY,
  pelicula_id INT REFERENCES videoclub.peliculas(pelicula_id)
);

CREATE TABLE videoclub.prestamos (
  prestamo_id SERIAL PRIMARY KEY,
  copia_id INT REFERENCES videoclub.copias(copia_id),
  socio_id INT REFERENCES videoclub.socios(socio_id),
  fecha_alquiler DATE,
  fecha_devolucion DATE
);
