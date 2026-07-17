-- Script para crear tabla de Logs del Sistema
-- Base de datos: SaintExperiences

USE SaintExperiences;
GO

-- Crear tabla de Logs del Sistema
CREATE TABLE LogsSistema(
    IdLog INT IDENTITY(1,1) PRIMARY KEY,
    IdUsuario INT NULL,
    Usuario VARCHAR(50) NULL,
    Accion VARCHAR(50) NOT NULL,
    TablaAfectada VARCHAR(50) NULL,
    RegistroId INT NULL,
    Descripcion VARCHAR(500) NULL,
    FechaHora DATETIME DEFAULT GETDATE(),
    Nivel VARCHAR(20) DEFAULT 'INFO',
    IP VARCHAR(50) NULL
);
GO

-- Insertar logs de prueba
INSERT INTO LogsSistema (IdUsuario, Usuario, Accion, TablaAfectada, RegistroId, Descripcion, Nivel) VALUES
    (1, 'admin', 'LOGIN', NULL, NULL, 'Usuario admin inició sesión exitosamente', 'INFO'),
    (2, 'usuario', 'LOGIN', NULL, NULL, 'Usuario usuario inició sesión exitosamente', 'INFO'),
    (1, 'admin', 'INSERT', 'ClientesSaintExperiences', 21, 'Nuevo cliente registrado: Juan Perez', 'INFO'),
    (1, 'admin', 'UPDATE', 'Eventos', 5, 'Evento actualizado: Graduación Promoción 2026', 'WARNING'),
    (2, 'usuario', 'DELETE', 'Inventario', 15, 'Producto eliminado: Carpa 3x3 m', 'ERROR');
GO

PRINT 'Tabla LogsSistema creada exitosamente con datos de prueba.';
GO
