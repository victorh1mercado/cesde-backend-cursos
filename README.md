# CESDE Backend Cursos - API REST

API REST desarrollada con **Java 17** y **Spring Boot 3** para la gestión de cursos y docentes.

## Requisitos Previos

- Java JDK 17 o superior
- MySQL / MariaDB (XAMPP)
- Maven (o la extensión de Java/Maven en Visual Studio Code)

## Base de Datos

1. Iniciar el servicio de **MySQL** en XAMPP.
2. Crear la base de datos y la estructura ejecutando el script en phpMyAdmin:

```sql
CREATE DATABASE IF NOT EXISTS cesde_cursos;
USE cesde_cursos;

CREATE TABLE docentes (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    documento VARCHAR(20) NOT NULL UNIQUE,
    correo VARCHAR(100) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE cursos (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    descripcion TEXT,
    duracion_semanas INT NOT NULL,
    precio DECIMAL(10,2) NOT NULL,
    fecha_inicio DATETIME NOT NULL,
    docente_id BIGINT,
    CONSTRAINT fk_cursos_docente FOREIGN KEY (docente_id) REFERENCES docentes(id) ON DELETE SET NULL
) ENGINE=InnoDB;
