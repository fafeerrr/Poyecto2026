-- Script para insertar administradores en la tabla Admins
-- Base de datos: SaintExperiences

USE SaintExperiences;
GO

-- Insertar 6 administradores
INSERT INTO Admins (Nombre, Apellido, Usuario, Contrasena, Correo) VALUES
    ('Fernando', 'Jimenez', 'ferjim', 'admin123', 'fernando@ricaldone.edu.sv'),
    ('Daniel', 'Martinez', 'danmar', 'admin123', 'daniel@ricaldone.edu.sv'),
    ('Kathy', 'Lopez', 'katlop', 'admin123', 'kathy@ricaldone.edu.sv'),
    ('Isaac', 'Ramirez', 'isaram', 'admin123', 'isaac@ricaldone.edu.sv'),
    ('Mario', 'Garcia', 'margar', 'admin123', 'mario@ricaldone.edu.sv'),
    ('Adriana', 'Castro', 'adrcas', 'admin123', 'adriana@ricaldone.edu.sv');
GO

PRINT '6 administradores insertados exitosamente.';
GO

-- Verificar los administradores insertados
SELECT * FROM Admins;
GO
