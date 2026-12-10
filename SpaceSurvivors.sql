create database if not exists SpaceSurvivors;
use SpaceSurvivors;

set foreign_key_checks = 0;

drop table if exists sesiones_evento;
drop table if exists proyectil_efectos;
drop table if exists powerup_efectos;
drop table if exists enemigos;
drop table if exists sesiones;
drop table if exists tipoenemigos;
drop table if exists tipo_proyectil;
drop table if exists efectos;
drop table if exists powerups;
drop table if exists eventos;
drop table if exists jugadores;

create table jugadores (
    id_jugador int auto_increment primary key,
    nombre varchar(100),
    email varchar(150),
    fecha_registro date,
    contrasenia varchar(255),
    admin boolean
);

create table sesiones (
    id_sesion int auto_increment primary key,
    id_jugador int,
    fecha_inicio datetime,
    fecha_fin datetime,
    puntuacion_final int,
    tiempo_final int,
    jefe_derrotado boolean,
    foreign key (id_jugador) references jugadores(id_jugador)
);

create table tipoenemigos (
    id_tipoen int auto_increment primary key,
    nombre varchar(100),
    descripcion varchar(255),
    comportamiento varchar(255)
);

create table tipo_proyectil (
    id_proyectil int auto_increment primary key,
    nombre varchar(100),
    danio int
);

create table efectos (
    id_efecto int auto_increment primary key,
    nombre varchar(100),
    descripcion varchar(255),
    duracion int,
    danio int,
    tick_intervalo int
);

create table enemigos (
    id_enemigo int auto_increment primary key,
    nombre varchar(100),
    vida_base int,
    velocidad decimal(8,2),
    punt int,
    id_tipoen int,
    id_proyectil int,
    foreign key (id_tipoen) references tipoenemigos(id_tipoen),
    foreign key (id_proyectil) references tipo_proyectil(id_proyectil)
);

create table proyectil_efectos (
    id_proyectilefecto int auto_increment primary key,
    id_efecto int,
    id_proyectil int,
    foreign key (id_efecto) references efectos(id_efecto),
    foreign key (id_proyectil) references tipo_proyectil(id_proyectil)
);

create table powerups (
    id_powerup int auto_increment primary key,
    nombre varchar(100),
    duracion int
);

create table powerup_efectos (
    id_powerupefecto int auto_increment primary key,
    id_efecto int,
    id_powerup int,
    foreign key (id_efecto) references efectos(id_efecto),
    foreign key (id_powerup) references powerups(id_powerup)
);

create table eventos (
    id_evento int auto_increment primary key,
    nombre varchar(100),
    duracion int,
    multijd boolean
);

create table sesiones_evento (
    id_sesionevento int auto_increment primary key,
    id_sesion int,
    id_evento int,
    foreign key (id_sesion) references sesiones(id_sesion),
    foreign key (id_evento) references eventos(id_evento)
);

insert into jugadores (nombre, email, fecha_registro, contrasenia, admin) values
('juan', 'juanperez@gmail.com', '2026-01-10', 'jnpz333', false),
('pedro', 'pedrogutierrez@gmail.com', '2026-01-12', 'pogz542', false),
('laura', 'lauragonzalez@gmail.com', '2026-01-15', 'lagz667', true);

insert into sesiones
(id_jugador, fecha_inicio, fecha_fin, puntuacion_final, tiempo_final, jefe_derrotado) values
(1, '2026-02-01 10:00:00', '2026-02-01 10:15:00', 1500, 900, false),
(2, '2026-02-02 11:00:00', '2026-02-02 11:20:00', 2000, 1200, true),
(3, '2026-02-03 12:00:00', '2026-02-03 12:10:00', 1000, 600, false);

insert into tipoenemigos (nombre, descripcion, comportamiento) values
('basico', 'enemigo comun', 'persigue al jugador'),
('rapido', 'enemigo de alta velocidad', 'ataca rapidamente'),
('fuerte', 'enemigo con mucha resistencia', 'avanza lentamente');

insert into tipo_proyectil (nombre, danio) values
('laser', 10),
('plasma', 20),
('explosivo', 35);

insert into efectos (nombre, descripcion, duracion, danio, tick_intervalo) values
('quemadura', 'causa dano por tiempo', 5, 10, 1),
('congelacion', 'reduce la velocidad', 4, 0, 1),
('veneno', 'causa dano progresivo', 8, 5, 2);

insert into enemigos
(nombre, vida_base, velocidad, punt, id_tipoen, id_proyectil) values
('alienigena', 100, 2.50, 100, 1, 1),
('dron de combate', 70, 5.00, 150, 2, 2),
('bestia mutante', 300, 10.00, 300, 3, 3);

insert into proyectil_efectos (id_efecto, id_proyectil) values
(1, 2),
(2, 1),
(3, 3);

insert into powerups (nombre, duracion) values
('escudo', 10),
('velocidad', 15),
('doble_puntuacion', 20);

insert into powerup_efectos (id_efecto, id_powerup) values
(1, 1),
(2, 2),
(3, 3);

insert into eventos (nombre, duracion, multijd) values
('invasion', 60, true),
('supervivencia', 120, false),
('lluvia de meteoros', 90, true);

insert into sesiones_evento (id_sesion, id_evento) values
(1, 1),
(2, 2),
(3, 3);

set foreign_key_checks = 1;
