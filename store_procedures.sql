DELIMITER //
CREATE PROCEDURE sp_registrar_jugador(
IN p_nombre VARCHAR(100),
IN p_email VARCHAR(150),
IN p_contrasenia VARCHAR(255)
)
BEGIN
INSERT INTO jugadores (nombre, email, fecha_registro, contrasenia, admin)
VALUES (p_nombre, p_email, CURDATE(), p_contrasenia, FALSE);
END //
DELIMITER ;

DELIMITER //
CREATE PROCEDURE sp_login(
IN p_email VARCHAR(150),
IN p_contrasenia VARCHAR(255)
)
BEGIN
SELECT
id_jugador,
nombre,
admin
FROM jugadores
WHERE email = p_email AND contrasenia = p_contrasenia;
END //
DELIMITER ;

DELIMITER //
CREATE PROCEDURE sp_iniciar_sesion(
IN p_id_jugador INT,
OUT p_id_sesion INT
)
BEGIN
INSERT INTO sesiones (id_jugador, fecha_inicio)
VALUES (p_id_jugador, NOW());
SET p_id_sesion = LAST_INSERT_ID();
END //
DELIMITER ;

DELIMITER //
CREATE PROCEDURE sp_finalizar_sesion(
IN p_id_sesion INT,
IN p_puntuacion INT,
IN p_jefe_derrotado BOOLEAN
)
BEGIN
UPDATE sesiones
SET
fecha_fin = NOW(),
puntuacion_final = p_puntuacion,
tiempo_final = TIMESTAMPDIFF(SECOND, fecha_inicio, NOW()),
jefe_derrotado = p_jefe_derrotado
WHERE id_sesion = p_id_sesion;
END //
DELIMITER ;

DELIMITER //
CREATE PROCEDURE sp_top_jugadores(IN p_limite INT)
BEGIN
SELECT
j.nombre,
MAX(s.puntuacion_final) AS mejor_puntuacion,
COUNT(s.id_sesion) AS partidas
FROM jugadores j
JOIN sesiones s ON s.id_jugador = j.id_jugador
GROUP BY j.id_jugador, j.nombre
ORDER BY mejor_puntuacion DESC
LIMIT p_limite;
END //
DELIMITER ;

DELIMITER //
CREATE PROCEDURE sp_estadisticas_jugador(IN p_id_jugador INT)
BEGIN
SELECT
COUNT(*) AS partidas,
ROUND(AVG(puntuacion_final), 2) AS promedio_puntos,
MAX(puntuacion_final) AS mejor_puntuacion,
SUM(tiempo_final) AS tiempo_total_seg,
SUM(jefe_derrotado) AS jefes_derrotados
FROM sesiones
WHERE id_jugador = p_id_jugador;
END //
DELIMITER ;

DELIMITER //
CREATE PROCEDURE sp_listar_enemigos()
BEGIN
SELECT
e.nombre AS enemigo,
e.vida_base,
e.velocidad,
e.punt,
te.nombre AS tipo,
te.comportamiento,
tp.nombre AS proyectil,
tp.danio,
ef.nombre AS efecto
FROM enemigos e
JOIN tipoenemigos te ON te.id_tipoen = e.id_tipoen
JOIN tipo_proyectil tp ON tp.id_proyectil = e.id_proyectil
LEFT JOIN proyectil_efectos pe ON pe.id_proyectil = tp.id_proyectil
LEFT JOIN efectos ef ON ef.id_efecto = pe.id_efecto
ORDER BY e.nombre;
END //
DELIMITER ;

DELIMITER //
CREATE PROCEDURE sp_efectos_de_powerup(IN p_id_powerup INT)
BEGIN
SELECT
p.nombre AS powerup,
p.duracion,
ef.nombre AS efecto,
ef.descripcion
FROM powerups p
JOIN powerup_efectos pe ON pe.id_powerup = p.id_powerup
JOIN efectos ef ON ef.id_efecto = pe.id_efecto
WHERE p.id_powerup = p_id_powerup;
END //
DELIMITER ;

DELIMITER //
CREATE PROCEDURE sp_eventos_de_sesion(IN p_id_sesion INT)
BEGIN
SELECT
ev.nombre,
ev.duracion,
ev.multijd
FROM sesiones_evento se
JOIN eventos ev ON ev.id_evento = se.id_evento
WHERE se.id_sesion = p_id_sesion;
END //
DELIMITER ;

-- registrar jugador no admin, se puede repetir el mail y el usuario
CALL sp_registrar_jugador('ana', 'ana@gmail.com', 'abc123');


-- esta es para iniciar sesiones
CALL sp_login('ana@gmail.com', 'abc123');


-- esta es para iniciar una partida de un usuario y te devuelve la id de la partida
CALL sp_iniciar_sesion(1, @nueva);
SELECT @nueva;


-- esta finaliza la sesion
CALL sp_finalizar_sesion(@nueva, 2500, TRUE);


-- este te llama al ranking, el numero que pones es la cantidad de jugadores del top que te muestra
CALL sp_top_jugadores(3);


-- te muestra partidas, promedio, mejor puntaje, tiempo total y jefes derrotados de un jugador
CALL sp_estadisticas_jugador(1);


-- lista los enemigos con su tipo, proyectil y efecto.
CALL sp_listar_enemigos();


-- muestra la duración y los efectos de un power-up.
CALL sp_efectos_de_powerup(1);


-- muestra los eventos de una partida.
CALL sp_eventos_de_sesion(1);

