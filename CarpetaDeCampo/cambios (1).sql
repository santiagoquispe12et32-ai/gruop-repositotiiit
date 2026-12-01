use SpaceSurvivors;

-- Columna para saber si la sesion termino derrotando a la Luna.
-- Si vuelves a correr tu script completo (que hace DROP TABLE Sesiones),
-- mejor agrega esta columna directamente dentro del create table Sesiones:
--     jefe_derrotado boolean default false,
alter table Sesiones add column jefe_derrotado boolean default false;

-- Tu script desactiva los foreign keys al inicio y nunca los reactiva
set foreign_key_checks = 1;
