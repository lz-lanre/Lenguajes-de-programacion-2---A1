create database Actividad_UNI;
use Actividad_UNI;
create table empleados (
empleado_id int identity (1,1) primary key,
nombre varchar (25),
apellido_paterno varchar (25),
apellido_materno varchar(25),
fecha_nacimiento date,
rfc varchar (20),
work_place varchar (6),
foreign key (work_place) references centro_trabajo(numero_centro),
puesto varchar (25),
foreign key (puesto) references puestos(nombre_puesto),
directivo bit
);
Create table puestos (
nombre_puesto varchar (25) primary key,
Descripcion_puesto varchar(200),
);
Create Table centro_trabajo (
numero_centro varchar(6) primary key,
nombre_centro varchar (50),
ciudad varchar (20),
);
Create Table directivos (
id_empleado int,
foreign key (id_empleado) references empleados (empleado_id),
centro_work varchar (6),
foreign key (centro_work) references centro_trabajo (numero_centro),
prestaciones varchar (10),
);

Insert into empleados (nombre,apellido_paterno,apellido_materno,fecha_nacimiento,rfc,work_place,puesto,directivo)
Values ('Luis Alberto','Zavala','Carreras','1989-01-12','ZACL890112XXX','049001','Vendedor',0);
Insert into empleados (nombre,apellido_paterno,apellido_materno,fecha_nacimiento,rfc,work_place,puesto,directivo)
Values ('Jesus','Vega','Castro','1988-03-26','VECL880326XXX','000202','Vendedor',0);
Insert into empleados (nombre,apellido_paterno,apellido_materno,fecha_nacimiento,rfc,work_place,puesto,directivo)
Values ('Jose','Lopez','Perez','1980-01-01','LOPJ800101XXX','049003','Gerente',1);
Insert into empleados (nombre,apellido_paterno,apellido_materno,fecha_nacimiento,rfc,work_place,puesto,directivo)
Values ('Maria','Castillo','Zavala','1993-12-03','CAZM931203XXX','000203','Vendedor',0);
Insert into empleados (nombre,apellido_paterno,apellido_materno,fecha_nacimiento,rfc,work_place,puesto,directivo)
Values ('Alma','Carreras','Favela','1963-02-03','CAFA630203XXX','000201','Gerente',1);


insert into centro_trabajo (numero_centro,nombre_centro,ciudad)
values ('000201','Tiendas Angel Flores Ropa','Culiacan');
insert into centro_trabajo (numero_centro,nombre_centro,ciudad)
values ('000202','Tiendas Angel Flores Muebles','Culiacan');
insert into centro_trabajo (numero_centro,nombre_centro,ciudad)
values ('000203','Tiendas Angel Flores Cajas','Culiacan');
insert into centro_trabajo (numero_centro,nombre_centro,ciudad)
values ('049001','La Primavera Ropa','Culiacan');
insert into centro_trabajo (numero_centro,nombre_centro,ciudad)
values ('049002','La Primavera Muebles','Culiacan');
insert into centro_trabajo (numero_centro,nombre_centro,ciudad)
values ('049003','La Primavera Cajas','Culiacan');

insert into puestos (nombre_puesto,Descripcion_puesto)
values ('Vendedor','Atender al cliente visitante, mantener orden y limpieza de area asignada, potenciar las ventas')
insert into puestos (nombre_puesto,Descripcion_puesto)
values ('Gerente','Gestionar area asignada, asegurando su optima operacion y rentabilidad')



select * from empleados;
select * from centro_trabajo;
select * from puestos;
select * from directivos;

drop table centro_trabajo;
drop table empleados;
drop table directivos;
drop table puestos;
