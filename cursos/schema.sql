CREATE DATABASE IF NOT EXISTS cesde_cursos;
USE cesde_cursos;

CREATE TABLE docentes (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    documento VARCHAR(20) NOT NULL UNIQUE,
    correo VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE cursos (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    descripcion TEXT,
    duracion_semanas INT NOT NULL,
    precio DECIMAL(10,2) NOT NULL,
    fecha_inicio DATETIME NOT NULL,
    docente_id BIGINT,
    FOREIGN KEY (docente_id) REFERENCES docentes(id) ON DELETE SET NULL
);

-- Datos iniciales de prueba
INSERT INTO docentes (nombre, documento, correo) VALUES
('Juan Pérez', '123456789', 'juan.perez@cesde.edu.co'),
('María Gómez', '987654321', 'maria.gomez@cesde.edu.co');

INSERT INTO cursos (nombre, descripcion, duracion_semanas, precio, fecha_inicio, docente_id) VALUES
('Desarrollo Backend', 'Curso de Spring Boot y JPA', 8, 1500000.00, '2026-09-01 08:00:00', 1),
('Desarrollo Frontend', 'Curso de React y Tailwind CSS', 6, 1200000.00, '2026-09-15 14:00:00', 2);