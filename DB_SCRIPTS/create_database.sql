-- Crear la base de datos SaintExperiences
-- MS SQL Server

-- Verificar si la base de datos ya existe y borrarla
IF EXISTS (SELECT name FROM sys.databases WHERE name = 'SaintExperiences')
BEGIN
    DROP DATABASE SaintExperiences;
    PRINT 'Base de datos existente eliminada.';
END
GO

-- Crear la base de datos
CREATE DATABASE SaintExperiences;
GO

PRINT 'Base de datos SaintExperiences creada exitosamente.';
