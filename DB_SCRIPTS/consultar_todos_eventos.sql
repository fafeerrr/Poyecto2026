-- Script para consultar todos los eventos de la base de datos
-- Base de datos: SaintExperiences

USE SaintExperiences;
GO

-- Consultar todos los eventos con información del cliente
SELECT 
    e.IdEvento,
    e.TipoEvento,
    e.NombreEvento,
    e.FechaEvento,
    e.HoraEvento,
    e.Lugar,
    e.CantidadInvitados,
    e.EstadoEvento,
    c.Nombre AS NombreCliente,
    c.Apellido AS ApellidoCliente,
    c.Correo AS CorreoCliente
FROM Eventos e
LEFT JOIN ClientesSaintExperiences c ON e.IdCliente = c.IdCliente
ORDER BY e.FechaEvento DESC;
GO

PRINT 'Consulta de todos los eventos ejecutada exitosamente.';
GO
