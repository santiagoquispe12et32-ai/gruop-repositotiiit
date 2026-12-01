use SpaceSurvivors;

-- 1) Comportamiento por tipo de enemigo: 'tirador', 'embestidor' o 'normal'
alter table TipoEnemigos add column comportamiento varchar(20) default 'normal';

update TipoEnemigos set comportamiento = 'tirador'    where nombre = 'basico';
update TipoEnemigos set comportamiento = 'embestidor' where nombre = 'rapido';
update TipoEnemigos set comportamiento = 'embestidor' where nombre = 'fuerte';

-- 2) Proyectil que dispara cada enemigo (NULL = no dispara)
alter table Enemigos add column id_proyectil int null;
alter table Enemigos add foreign key (id_proyectil) references TipoProyectil(id_proyectil);

update Enemigos set id_proyectil = 3 where nombre = 'alienigena';   -- explosivo (veneno)

-- 3) Nuevo enemigo tirador con proyectil venenoso
insert into Enemigos (nombre, vida_base, velocidad, punt, id_tipoEN, id_proyectil)
values ('nave toxica', 120, 2.00, 200, 1, 2);                       -- plasma (quemadura)  

-- Efectos de cada proyectil (ya los tienes en ProyectilEfectos):
--   laser     -> congelacion (ralentiza)
--   plasma    -> quemadura   (dano por tiempo)
--   explosivo -> veneno      (dano progresivo)
-- Para cambiar cual envenena, edita la tabla ProyectilEfectos.
--
-- Si vuelves a correr tu script completo, agrega estas columnas dentro de los
-- create table (comportamiento en TipoEnemigos, id_proyectil en Enemigos) y estos
-- inserts, porque el DROP TABLE las borra.
