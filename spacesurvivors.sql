CREATE DATABASE IF NOT EXISTS SpaceSurvivors 
CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE SpaceSurvivors;

SET FOREIGN_KEY_CHECKS = 0;

DROP TABLE IF EXISTS PowerUp_Efectos;
DROP TABLE IF EXISTS ProyectilEfectos;
DROP TABLE IF EXISTS Sesiones;
DROP TABLE IF EXISTS Enemigos;
DROP TABLE IF EXISTS TipoEnemigos;
DROP TABLE IF EXISTS TipoProyectil;
DROP TABLE IF EXISTS Efectos;
DROP TABLE IF EXISTS PowerUps;
DROP TABLE IF EXISTS Eventos;
DROP TABLE IF EXISTS Jugadores;

CREATE TABLE Jugadores (
    id_jugador INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    fecha_registro DATE DEFAULT (CURRENT_DATE),
    contrasenia VARCHAR(255) NOT NULL,
    admin BOOLEAN DEFAULT FALSE
);

CREATE TABLE Sesiones (
    id_sesion INT AUTO_INCREMENT PRIMARY KEY,
    id_jugador INT NOT NULL,
    fecha_inicio DATETIME NOT NULL,
    fecha_fin DATETIME,
    puntuacion_final INT DEFAULT 0,
    tiempo_final INT DEFAULT 0,
    FOREIGN KEY (id_jugador) REFERENCES Jugadores(id_jugador) ON DELETE CASCADE
);

CREATE TABLE TipoEnemigos (
    id_tipoEN INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    descripcion VARCHAR(255)
);

CREATE TABLE Enemigos (
    id_enemigo INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    vida_base INT NOT NULL,
    velocidad DECIMAL(8,2) NOT NULL,
    punt INT NOT NULL,
    id_tipoEN INT,
    FOREIGN KEY (id_tipoEN) REFERENCES TipoEnemigos(id_tipoEN) ON DELETE SET NULL
);

CREATE TABLE TipoProyectil (
    id_proyectil INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    danio INT NOT NULL
);

CREATE TABLE Efectos (
    id_efecto INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    descripcion VARCHAR(255),
    duracion INT NOT NULL,
    danio INT DEFAULT 0,
    tick_intervalo INT DEFAULT 1
);

CREATE TABLE ProyectilEfectos (
    id_proyectilefecto INT AUTO_INCREMENT PRIMARY KEY,
    id_efecto INT NOT NULL,
    id_proyectil INT NOT NULL,
    FOREIGN KEY (id_efecto) REFERENCES Efectos(id_efecto) ON DELETE CASCADE,
    FOREIGN KEY (id_proyectil) REFERENCES TipoProyectil(id_proyectil) ON DELETE CASCADE
);

CREATE TABLE PowerUps (
    id_powerup INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    duracion INT NOT NULL
);

CREATE TABLE PowerUp_Efectos (
    id_powerupEfecto INT AUTO_INCREMENT PRIMARY KEY,
    id_efecto INT NOT NULL,
    id_powerup INT NOT NULL,
    FOREIGN KEY (id_efecto) REFERENCES Efectos(id_efecto) ON DELETE CASCADE,
    FOREIGN KEY (id_powerup) REFERENCES PowerUps(id_powerup) ON DELETE CASCADE
);

CREATE TABLE Eventos (
    id_evento INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    duracion INT NOT NULL,
    multiJG BOOLEAN DEFAULT FALSE
);

SET FOREIGN_KEY_CHECKS = 1;

-- INSERCIÓN DE DATOS DE PRUEBA --

INSERT INTO Jugadores (nombre, email, fecha_registro, contrasenia, admin) VALUES
('juan', 'juanperez@gmail.com', '2026-01-10', 'jnpz333', FALSE),
('pedro', 'pedrogutierrez@gmail.com', '2026-01-12', 'pogz542', FALSE),
('laura', 'lauragonzalez@gmail.com', '2026-01-15', 'lagz667', TRUE);

INSERT INTO Sesiones (id_jugador, fecha_inicio, fecha_fin, puntuacion_final, tiempo_final) VALUES
(1, '2026-02-01 10:00:00', '2026-02-01 10:15:00', 1500, 900),
(2, '2026-02-02 11:00:00', '2026-02-02 11:20:00', 2000, 1200),
(3, '2026-02-03 12:00:00', '2026-02-03 12:10:00', 1000, 600);

INSERT INTO TipoEnemigos (nombre, descripcion) VALUES
('basico', 'Enemigo común'),
('rapido', 'Enemigo de alta velocidad'),
('fuerte', 'Enemigo con mucha resistencia');

INSERT INTO Enemigos (nombre, vida_base, velocidad, punt, id_tipoEN) VALUES
('alienigena', 100, 2.50, 100, 1),
('dron de combate', 70, 8.50, 150, 2),
('bestia mutante', 300, 1.50, 300, 3);

INSERT INTO TipoProyectil (nombre, danio) VALUES
('laser', 10),
('plasma', 20),
('explosivo', 35);

INSERT INTO Efectos (nombre, descripcion, duracion, danio, tick_intervalo) VALUES
('quemadura', 'Causa daño por tiempo', 5, 10, 1),
('congelacion', 'Reduce la velocidad', 4, 0, 1),
('veneno', 'Causa daño progresivo', 8, 5, 2),
('invulnerabilidad', 'Absorbe daño recibido', 10, 0, 1),
('prisa', 'Aumenta la velocidad de movimiento', 15, 0, 1),
('multiplicador_x2', 'Duplica los puntos obtenidos', 20, 0, 1);

INSERT INTO ProyectilEfectos (id_efecto, id_proyectil) VALUES
(1, 2),
(2, 1),
(3, 3);

INSERT INTO PowerUps (nombre, duracion) VALUES
('escudo', 10),
('velocidad', 15),
('doble_puntuacion', 20);

INSERT INTO PowerUp_Efectos (id_efecto, id_powerup) VALUES
(4, 1),
(5, 2),
(6, 3);

INSERT INTO Eventos (nombre, duracion, multiJG) VALUES
('invasion', 60, TRUE),
('supervivencia', 120, FALSE),
('lluvia de meteoros', 90, TRUE);
