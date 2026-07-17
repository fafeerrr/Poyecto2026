-- Script para insertar 10 nuevos registros de eventos
-- Base de datos: SaintExperiences

USE SaintExperiences;
GO

-- Insertar 10 nuevos eventos
INSERT INTO Eventos (IdCliente, TipoEvento, NombreEvento, FechaEvento, HoraEvento, Lugar, CantidadInvitados, EstadoEvento) VALUES
    (1, 'Boda', 'Boda de Roberto y Claudia', '2027-01-20', '16:00:00', 'Hotel Real Intercontinental', 200, 'Programado'),
    (2, 'Evento Corporativo', 'Aniversario Empresa ABC', '2027-02-10', '19:00:00', 'Crowne Plaza', 150, 'Programado'),
    (3, 'Cumpleaños', 'Cumpleaños #40 de Luis', '2027-03-15', '18:30:00', 'Quinta San Antonio', 80, 'Programado'),
    (4, 'Quinceaños', 'XV Años de Valentina', '2027-04-05', '17:00:00', 'Hotel Barceló', 180, 'Programado'),
    (5, 'Graduación', 'Graduación Técnica 2027', '2027-05-12', '16:00:00', 'CIFCO', 300, 'Programado'),
    (6, 'Conferencia', 'Conferencia de Marketing', '2027-06-08', '09:00:00', 'Hotel Holiday Inn', 200, 'Programado'),
    (7, 'Baby Shower', 'Baby Shower de Daniela', '2027-07-20', '15:00:00', 'Salón El Encanto', 65, 'Programado'),
    (8, 'Fiesta Privada', 'Fiesta de Fin de Año', '2027-12-15', '20:00:00', 'Quinta Las Palmeras', 140, 'Programado'),
    (9, 'Evento Corporativo', 'Lanzamiento Producto XYZ', '2027-08-25', '10:00:00', 'Hotel Sheraton Presidente', 250, 'Programado'),
    (10, 'Boda', 'Boda de Carlos y Andrea', '2027-09-30', '17:30:00', 'Hacienda Los Miranda', 220, 'Programado');

GO

PRINT '10 nuevos eventos insertados exitosamente.';
GO
