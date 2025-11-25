-- Esquema principal para las tablas equivalentes de Mongo
create table if not exists sensores (
   identificador          varchar(255) primary key,
   tipo_dispositivo       jsonb,
   marca                  jsonb,
   protocolo_comunicacion jsonb,
   modelo                 varchar(255),
   categoria              varchar(255),
   iccid                  varchar(255),
   numero_telefono        varchar(255),
   vehiculo               jsonb,
   proveedor              jsonb,
   reporta_ubic_gps       boolean
);

create table if not exists vehiculo (
   placa                varchar(50) primary key,
   tipo_de_vehiculo     jsonb not null,
   marca_vehiculo       jsonb,
   modelo               numeric,
   color                varchar(50),
   unidad_de_medida     jsonb,
   capacidad            numeric,
   km_galon             numeric,
   flota                jsonb,
   tipo_de_combustible  jsonb,
   tipo_de_transmision  jsonb,
   numero_de_motor      varchar(50),
   numero_de_chasis     varchar(50),
   inicio_de_soat       timestamptz,
   fin_soat             timestamptz,
   inicio_tecnomecanica timestamptz,
   fin_tecnomecanica    timestamptz,
   foto_vehiculo        jsonb,
   ubicacion            jsonb,
   responsable          varchar(300)
);

create table if not exists programacion_rutas (
   id                                 uuid default gen_random_uuid() primary key,
   tipo_de_producto_a_transportar     jsonb,
   conductor                          jsonb,
   vehiculo                           jsonb,
   trailer                            jsonb,
   itinerario                         jsonb,
   fecha_creacion                     timestamptz,
   fecha_inicio                       timestamptz,
   fecha_fin                          timestamptz,
   cumplimiento                       jsonb,
   distancia                          varchar(255),
   id_asignacion                      numeric,
   codigo_asignacion                  jsonb,
   cantidad_de_producto_a_transportar numeric,
   fecha_cierre_torre_control         timestamptz
);

create table if not exists creacion_itinerario (
   id                    uuid default gen_random_uuid() primary key,
   nombre_del_itinerario varchar(255) not null,
   id_itinerario         varchar(255),
   tipo_de_operacion     jsonb
);

create table if not exists asignacion_puntos_itinerario (
   id                   uuid default gen_random_uuid() primary key,
   itinerario           jsonb not null,
   tipo_de_punto        jsonb not null,
   punto_del_itinerario jsonb not null,
   orden_de_ejecucion   integer,
   tiempo_presupuestado integer not null,
   protocolo            jsonb,
   estado_itinerario    jsonb
);

create table if not exists geofence (
   id_oid          varchar(255) primary key,
   id              varchar(255) not null,
   name            varchar(255) not null,
   paths           jsonb not null,
   options         jsonb not null,
   center          jsonb not null,
   isactive        boolean not null,
   _locationclient varchar(255),
   _status         boolean,
   _insert_date    timestamptz,
   _insert_user_id varchar(255),
   __v             integer
);

create table if not exists mapa_operativo (
   id                  uuid default gen_random_uuid() primary key,
   sensor              jsonb,
   tipo_de_reporte     varchar(255),
   alerta_id           varchar(255),
   modo_alerta         varchar(255),
   tipo_stt            varchar(255),
   alerta_stt          varchar(255),
   fecha               timestamptz,
   velocidad           varchar(255),
   localizacion_grados varchar(255),
   estado_motor        varchar(255),
   intencidad_senal    varchar(255),
   red                 varchar(255),
   ubicacion           jsonb
);

create table if not exists ejecucion_puntos_itinerario (
   id                   uuid default gen_random_uuid() primary key,
   itinerario_asignado  jsonb,
   punto_del_itinerario jsonb,
   ubicacion_ejecutada  jsonb,
   fecha_ejecutada      timestamptz,
   distancia_aproximada varchar(255),
   estado_del_punto     varchar(255),
   tiempo_aproximado    varchar(255),
   ejecutado            boolean,
   orden                integer,
   punto_expirado       boolean
);

create table if not exists historico_temperatura (
   id            uuid default gen_random_uuid() primary key,
   gps           jsonb,
   fecha_reporte timestamptz,
   temperatura   numeric
);