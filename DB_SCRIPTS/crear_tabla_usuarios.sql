-- Script para crear tabla de Usuarios para el sistema de login
-- Base de datos: SaintExperiences

USE SaintExperiences;
GO

-- Crear tabla de Usuarios
CREATE TABLE Usuarios(
    IdUsuario INT IDENTITY(1,1) PRIMARY KEY,
    Usuario VARCHAR(50) NOT NULL,
    Contrasena VARCHAR(50) NOT NULL,
    Correo VARCHAR(100),
    Rol VARCHAR(20) NOT NULL,
    FechaRegistro DATE DEFAULT GETDATE()
);
GO

-- Insertar usuarios de prueba
INSERT INTO Usuarios (Usuario, Contrasena, Correo, Rol) VALUES
    ('admin', 'admin123', 'admin@saintexperiences.com', 'Administrador'),
    ('usuario', 'usuario123', 'usuario@saintexperiences.com', 'Usuario'),
    ('maria', 'maria123', 'maria.lopez@hotmail.com', 'Usuario'),
    ('juan', 'juan123', 'juan.perez@gmail.com', 'Usuario');
GO

PRINT 'Tabla Usuarios creada exitosamente con datos de prueba.';
GO
