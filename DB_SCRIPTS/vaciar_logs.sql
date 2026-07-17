-- Script para vaciar la tabla LogsSistema
-- Base de datos: SaintExperiences

USE SaintExperiences;
GO

-- Eliminar todos los registros de la tabla LogsSistema
DELETE FROM LogsSistema;
GO

PRINT 'Tabla LogsSistema vaciada exitosamente.';
GO
