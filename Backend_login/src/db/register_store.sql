-- crear la base de datos si no existe
CREATE DATABASE register store;
USE registre_store;

--Crear tabla personas
CREATE TABLE personas (
    id_personas INT AUTO_INCREMENT PRIMARY KEY,  --IDENTIFICAR UNICO AUTOINCREMENTAL
    nombre VARCHAR(100)                          --CADENA PARA EL NOMBRE
    apellido VARCHAR(100),                       --CADENA PARA EL APELLIDO
    tipo_identificacion VARCHAR(50)              --TIPO DE DOCUMENTO: CC, TI,CE,ETC.
    nuip INT,
    email VARCHAR(100),
    clave VARCHAR(500),
    salacio DECIMAL(10,2),
    activo BOOLEAN DEFAULT TRUE,                --VALOR BOOLENO: 1 (ACTIVO), 0 (INACTIVO)
    fecha_registro DATE DEFAULT (CURRENT_DATE),   --FECHA EN LA QUE SE REGISTRA A LA PERSONA
    imagen LONGBLOB                       -- IMAGEN EN BINARIO (PARA SUBIR UNA FOTO)
);

--VER LOS REGISTROS ACTUAES DE LA TABLA PERSONAS
select * from personas;


--crear tabla usuarios
CREATE TABLE usuarios(
    id_usuario INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100),
    apellido VARCHAR(100),
    telefono VARCHAR(20),
    email VARCHAR(100) unique,
    clave VARCHAR(500),
    rol ENUM('cliente', 'admin','super_usuario') DEFAULT 'cliente',
    fecha_registro DATETIME DEFAULT CURRENT_TIMESTAMP
);

select * from usuarios;

--crear tabla productos con campo stock calculado
CREATE TABLE productos(
    id_productos INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    descripcion TEXT,
    categoria VARCHAR(100),
    entradas INT DEFAULT 0,
    salidas INT DEFAULT 0,
    stock INT AS(entradas - salidas) VIRTUAL,
    precio DECIMAL(10,2) NOT NULL,
    imagen LONGBLOB,
    fecha_registro DATATIME DEFAULT CURRENT_TIMESTAMP
);

--VER LOS REGISTROS ACTUALES DE LA TABLA PRODUCTOS
SELECT * FROM productos;