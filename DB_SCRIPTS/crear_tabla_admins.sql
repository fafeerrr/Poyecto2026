-- Script para crear la tabla de Administradores
-- Base de datos: SaintExperiences

USE SaintExperiences;
GO

-- Crear tabla de Administradores
CREATE TABLE Admins(
    IdAdmin INT IDENTITY(1,1) PRIMARY KEY,
    Nombre VARCHAR(50) NOT NULL,
    Apellido VARCHAR(50),
    Usuario VARCHAR(50) NOT NULL UNIQUE,
    Contrasena VARCHAR(50) NOT NULL,
    Correo VARCHAR(100),
    FechaRegistro DATE DEFAULT GETDATE()
);
GO

PRINT 'Tabla Admins creada exitosamente.';
GO
