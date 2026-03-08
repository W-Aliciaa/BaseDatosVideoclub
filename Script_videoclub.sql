-- Añado la instrucción de creación de schema.
create schema if not exists videoclub;


set schema 'videoclub';

create table if not exists TIPO_IDENTIFICADOR (
	id_tipo serial primary key,
	tipo_identificador varchar(20) not null

);

create table if not exists DIRECCION(
	id_direccion serial primary key,
	cod_postal int not null,
	calle varchar(100) not null,
	numero int,
	piso varchar(10)
);

create table if not exists SOCIO(
	id_socio serial primary key,
	nombre varchar(20) not null,
	apellido1 varchar(20) not null,
	apellido2 varchar(20),
	fecha_nacimiento date not null,
	telefono int not null,
	id_tipo int not null,
	num_identificador varchar(50) not null,
	id_direccion int,
	constraint fk_socio_identificador foreign key (id_tipo) references TIPO_IDENTIFICADOR(id_tipo),
	constraint fk_socio_direccion foreign key (id_direccion) references DIRECCION(id_direccion)

);

create table if not exists PELICULA(
	id_pelicula serial primary key,
	titulo varchar(50) not null,
	genero varchar(20) not null,
	director varchar(50) not null,
	sinopsis varchar(200) not null
);

create table if not exists COPIA(
	id_copia serial primary key,
	id_pelicula int not null,
	constraint fk_pelicula_copia foreign key (id_pelicula) references PELICULA(id_pelicula)
);

create table if not exists PRESTADO(
	id_socio int not null,
	id_copia int not null,
	fecha_llevado date not null,
	fecha_devuleto date,
	constraint pk_prestamo primary key (id_socio, id_copia, fecha_llevado),
	constraint fk_copia_prestado foreign key (id_copia) references COPIA(id_copia),
	constraint fk_socio_prestado foreign key (id_socio) references SOCIO(id_socio)
);

--INSERTAR INFORMACION
insert into TIPO_IDENTIFICADOR (tipo_identificador)
values 
('DNI'),
('Pasaporte'),
('NIE');

insert into DIRECCION (cod_postal, calle, numero, piso)
values
(46001,'calle colon',10,'3a'),
(46002,'calle xativa',5,'2b'),
(46003,'calle la paz',7,'1c');

insert into SOCIO (nombre, apellido1, apellido2, fecha_nacimiento, telefono, id_tipo, num_identificador, id_direccion)
values
('juan','perez','lopez','1990-05-10',600111222,1,'12345678a',1),
('ana','martinez','gil','1985-03-21',600333444,2,'23456789b',2);

insert into PELICULA (titulo, genero, director, sinopsis)
values
('matrix','ciencia ficcion','wachowski','pelicula de realidad simulada'),
('titanic','drama','james cameron','historia del barco titanic');

insert into COPIA (id_copia, id_pelicula)
values
(1,1),
(2,2),
(3,1);

insert into PRESTADO (id_socio, id_copia, fecha_llevado, fecha_devuleto)
values
(1,1,'2024-01-10','2024-01-15'),
(2,2,'2024-01-12','2024-01-18');

select 
    p.titulo,
    count(c.id_copia) as copias_disponibles
from  COPIA c
join PELICULA p 
on c.id_pelicula = p.id_pelicula
left join PRESTADO pr 
on c.id_copia = pr.id_copia and pr.fecha_devuleto is null
where pr.id_copia is null
group by p.titulo
order by p.titulo;