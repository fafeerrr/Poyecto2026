CREATE DATABASE SaintExperiences;

USE SaintExperiences;

CREATE TABLE Inventario(
IdProducto INT IDENTITY(1,1) PRIMARY KEY,
Nombre VARCHAR(50),
Descripción VARCHAR(100),
StockMinimo INT,
Stock INT,
Precio DECIMAL (10,2)
);

INSERT INTO Inventario VALUES
    ('Silla plastica blanca','Silla para eventos',50,200,12.00),
    ('Mesa rectangular', 'Mesa plegable de 1.80 m', 5, 20, 95.00),
    ('Silla Tiffany', 'Silla elegante de resina', 20, 180, 38.00),
    ('Mantel blanco', 'Mantel para mesa redonda', 15, 100, 15.00),
    ('Mantel negro', 'Mantel para mesa rectangular', 10, 60, 18.00),
    ('Funda para silla', 'Funda elastica blanca', 30, 250, 5.50),
    ('Lazo para silla', 'Lazo decorativo de satin', 30, 300, 2.00),
    ('Carpa 3x3 m', 'Carpa plegable impermeable', 2, 8, 180.00),
    ('Carpa 6x6 m', 'Carpa para eventos grandes', 2, 4, 450.00),
    ('Tarima modular', 'Plataforma para escenario', 4, 24, 120.00),
    ('Escalera para tarima', 'Escalera metalica', 2, 6, 75.00),
    ('Bocina activa', 'Bocina profesional de 15 pulgadas', 2, 12, 320.00),
    ('Subwoofer', 'Subwoofer activo de 18 pulgadas', 2, 8, 450.00),
    ('Microfono inalambrico', 'Microfono profesional', 2, 10, 95.00),
    ('Microfono de diadema', 'Microfono manos libres', 2, 8, 80.00),
    ('Consola de audio', 'Mezcladora de 16 canales', 1, 4, 650.00),
    ('Proyector', 'Proyector Full HD', 1, 5, 550.00),
    ('Pantalla de proyeccion', 'Pantalla de 120 pulgadas', 2, 6, 180.00),
    ('Pantalla LED', 'Panel LED modular', 1, 2, 260.00),
    ('Reflector LED', 'Luz LED RGB', 4, 20, 45.00),
    ('Cabeza movil LED', 'Luz inteligente DMX', 2, 12, 220.00),
    ('Maquina de humo', 'Maquina profesional', 1, 5, 150.00),
    ('Maquina de burbujas', 'Maquina automatica', 1, 4, 90.00),
    ('Generador electrico', 'Generador de respaldo', 1, 3, 950.00),
    ('Extension electrica 20 m', 'Cable de uso pesado', 5, 25, 28.00),
    ('Regleta multicontacto', 'Regleta de 6 salidas', 5, 20, 15.00),
    ('Cable XLR', 'Cable para audio de 10 metros', 10, 40, 18.00),
    ('Cable HDMI', 'Cable HDMI de 5 metros', 10, 30, 12.00),
    ('Cable de alimentacion', 'Cable de corriente', 10, 35, 10.00),
    ('Arreglo floral artificial', 'Decoracion floral', 5, 30, 35.00),
    ('Arco decorativo', 'Arco para eventos', 2, 5, 180.00),
    ('Fondo para fotografias', 'Backing para fotos', 2, 6, 250.00),
    ('Letras luminosas', 'Letras LED gigantes', 27, 54, 40.00),
    ('Maquina de algodon de azucar', 'Equipo para catering', 1, 2, 180.00),
    ('Maquina de palomitas', 'Maquina profesional', 1, 2, 220.00),
    ('Hielera grande', 'Hielera con ruedas', 2, 8, 75.00),
    ('Ventilador industrial', 'Ventilador de piso', 2, 10, 130.00),
    ('Aire acondicionado portatil', 'Equipo portatil de 12000 BTU', 1, 3, 650.00),
    ('Cinta de seguridad', 'Cinta para delimitar areas', 5, 25, 18.00),
    ('Silla plegable', 'Silla metálica plegable para eventos', 20, 100, 20.00);


---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

CREATE TABLE Clientes(
IdCliente INT IDENTITY(1,1) PRIMARY KEY,
Nombre VARCHAR (50),
Apellido VARCHAR (50),
Edad INT,
Genero VARCHAR (15),
Telefono VARCHAR (15),
Correo VARCHAR (50),
Direccion VARCHAR (50),
FechaRegistro DATE
);


    INSERT INTO Clientes VALUES 
    ('Juan', 'Perez', 28, 'Masculino', '7123-4567', 'juan.perez@gmail.com', 'Col. Escalón #123, San Salvador', '2026-01-11'),
    ('Maria', 'Lopez', 45, 'Femenino', '7234-5678', 'maria.lopez@hotmail.com', 'Av. Roosevelt #45, Santa Ana', '2026-01-12'),
    ('Carlos', 'Martinez', 23, 'Masculino', '7345-6789', 'carlos.martinez@yahoo.com', 'Residencial Las Flores, San Miguel', '2026-01-15'),
    ('Fernando', 'Velado', 54, 'Masculino', '7532-2634', 'fernando@yahoo.com', 'Col. Miramonte #78, San Salvador', '2026-01-17'),
    ('Ana', 'Gomez', 23, 'Femenina', '7456-7890', 'ana.gomez@yahoo.com', 'Col. Miramonte #78, San Salvador', '2026-02-17'),
    ('Luis', 'Villanueva', 19, 'Masculino', '7439-4532', 'luisvilla@hotmail.com', 'Barrio El Centro, Sonsonate', '2026-02-18'),
    ('Sofia', 'Rivera', 22, 'Femenino', '7678-9012', 'rivera@yahoo.com', 'Col. San Benito, La Libertad', '2026-02-20'),
    ('Josue', 'Ramirez', 21, 'Masculino', '7789-0123', 'ramirezjosue@gmail.com', 'Residencial Primavera, Usulután', '2026-02-26'),
    ('Valeria', 'Castro', 18, 'Femenina', '7890-1234', 'valeria@gmail.com', 'Col. Escalón #56, San Salvador', '2026-03-02'),
    ('Miguel', 'Torres', 34, 'Masculino', '7012-3456', 'miguel.torres@yahoo.com', 'Col. Miramonte #78, San Salvador', '2026-03-04'),
    ('Andres', 'Maravilla', 59, 'Masculino', '7111-2233', 'maravilla4@gmail.com', 'Col. Escalón #123, San Salvador', '2026-03-10'),
    ('Brittany', 'Lopez', 36, 'Femenino', '7222-3344', 'brittany35@hotmail.com', 'Av. Roosevelt #45, Santa Ana', '2026-03-16'),
    ('Fernando', 'Colocho', 67, 'Masculino', '7333-4455', 'colochofernando@yahoo.com', 'Residencial Las Flores, San Miguel', '2026-04-20'),
    ('Gabriela', 'Ortiz', 51, 'Femenino', '7444-5566', 'gabyuip@yahoo.com', 'Col. Miramonte #78, San Salvador', '2026-04-25'),
    ('Kevin', 'Vasquez', 23, 'Masculino', '7555-6677', 'kevin@yahoo.com', 'Col. Miramonte #78, San Salvador', '2026-05-18'),
    ('Melissa', 'Aguilar', 18, 'Femenino', '7666-7788', 'meliagui1243@hotmail.com', 'Barrio El Centro, Sonsonate', '2026-06-12'),
    ('Oscar', 'Navarro', 47, 'Masculino', '7777-8899', 'oscar@yahoo.com', 'Col. San Benito, La Libertad', '2026-08-16'),
    ('Natalia', 'Roja', 24, 'Femenino', '7888-9900', 'natiroja@gmail.com', 'Residencial Primavera, Usulután', '2026-08-25'),
    ('Sebastian', 'Castro', 18, 'Masculino', '7999-1011', 'sebastian@gmail.com', 'Col. Escalón #56, San Salvador', '2026-08-26'),
    ('Elias', 'Carpio', 25, 'Masculino', '7000-2122', 'carpio@yahoo.com', 'Col. Miramonte #78, San Salvador', '2026-08-28');
  
----------------------------------------------------------------------------------------------------------------------------------------------------------------------

CREATE TABLE Eventos(
    IdEvento INT IDENTITY(1,1) PRIMARY KEY,
    IdCliente INT,
    TipoEvento VARCHAR(50),
    NombreEvento VARCHAR(100),
    FechaEvento DATE,
    HoraEvento TIME,
    Lugar VARCHAR(150),
    CantidadInvitados INT,
    EstadoEvento VARCHAR(20),

    FOREIGN KEY (IdCliente)
    REFERENCES Clientes(IdCliente)
);


    INSERT INTO Eventos VALUES 
    (1,'Evento Corporativo','Lanzamiento Empresarial','2026-01-15','09:00:00','Hotel Real Intercontinental',250,'Programado'),
    (2,'Boda','Boda de María y José','2026-02-14','17:00:00','Hotel Sheraton Presidente',180,'Confirmado'),
    (3,'Cumpleaños','Cumpleaños #30 de Carlos','2026-03-07','16:00:00','Quinta Monte Carlo',90,'En curso'),
    (4,'Baby Shower','Baby Shower de Ana','2026-03-21','15:00:00','Salón El Encanto',60,'Pendiente'),
    (5,'Graduación','Graduación Promoción 2026','2026-04-11','17:30:00','CIFCO',350,'Confirmado'),
    (6,'Conferencia','Conferencia Tecnológica','2026-04-25','08:30:00','Crowne Plaza',400,'Confirmado'),
    (7,'Quinceaños','XV Años de Sofía','2026-05-09','18:30:00','Hotel Barceló',200,'En Preparación'),
    (8,'Fiesta Privada','Fiesta de Aniversario','2026-05-23','19:00:00','Quinta Las Palmeras',120,'Confirmado'),
    (9,'Boda','Boda de Miguel y Fernanda','2026-06-13','18:00:00','Hacienda Los Miranda',220,'Pendiente'),
    (10,'Graduación','Graduación Universitaria','2026-06-27','17:00:00','Hotel Hilton',300,'Finalizado'),
    (11,'Evento Corporativo','Convención Empresarial','2026-07-11','09:00:00','Hotel Terraza',280,'Finalizado'),
    (12,'Cumpleaños','Cumpleaños #25 de Gabriela','2026-07-25','15:30:00','Quinta San Antonio',100,'Confirmado'),
    (13,'Conferencia','Seminario de Negocios','2026-08-08','08:00:00','Hotel Holiday Inn',180,'Confirmado'),
    (14,'Baby Shower','Baby Shower de Patricia','2026-08-22','14:00:00','Salón Primavera',70,'Confirmado'),
    (15,'Boda','Boda de Andrés y Sofía','2026-09-05','17:30:00','Hotel Crowne Plaza',210,'Confirmado'),
    (16,'Fiesta Privada','Aniversario Familiar','2026-09-19','18:30:00','Quinta Los Olivos',110,'En Preparación'),
    (17,'Graduación','Graduación Colegio ABC','2026-10-10','16:30:00','CIFCO',320,'Confirmado'),
    (18,'Quinceaños','XV Años de Melissa','2026-10-24','18:00:00','Hotel Barceló',190,'Confirmado'),
    (19,'Evento Corporativo','Presentación de Proyecto','2026-11-14','10:00:00','Hotel Sheraton Presidente',150,'En Curso'),
    (20,'Cumpleaños','Cumpleaños de Natalia','2026-12-05','19:00:00','Quinta Las Flores',130,'Pendiente');

----------------------------------------------------------------------------------------------------------------------------------------------------------------------
CREATE TABLE Ingresos(
IdIngreso INT IDENTITY(1,1) PRIMARY KEY,
Concepto VARCHAR (100),
Monto DECIMAL (10,2),
MetodoPago VARCHAR (30),
FechaIngreso DATE,
EstadoPago VARCHAR (30),
IdCliente INT,
FOREIGN KEY (IdCliente)
REFERENCES Clientes(IdCliente)
);

    INSERT INTO Ingresos VALUES ('Anticipo Evento Corporativo',1800.00,'Transferencia','2025-12-20','Pagado',1),
    ('Anticipo Boda',2500.00,'Tarjeta de Crédito','2026-01-10','Pagado',2),
    ('Cumpleaños',850.00,'Efectivo','2026-02-15','Pagado',3),
    ('Baby Shower',700.00,'Transferencia','2026-03-01','Pendiente',4),
    ('Graduación',1900.00,'Cheque','2026-03-20','Pagado',5),
    ('Conferencia',3200.00,'Transferencia','2026-04-02','Pagado',6),
    ('Quinceaños',2400.00,'Tarjeta de Débito','2026-04-20','Pagado',7),
    ('Fiesta Privada',1500.00,'Efectivo','2026-05-05','Pagado',8),
    ('Boda',5100.00,'Transferencia','2026-05-30','Pendiente',9),
    ('Graduación',2200.00,'Cheque','2026-06-15','Pagado',10),
    ('Evento Corporativo',3500.00,'Transferencia','2026-06-28','Pagado',11),
    ('Cumpleaños',950.00,'Tarjeta de Crédito','2026-07-12','Pagado',12),
    ('Conferencia',2700.00,'Transferencia','2026-07-30','Pendiente',13),
    ('Baby Shower',650.00,'Efectivo','2026-08-10','Pagado',14),
    ('Boda',5400.00,'Transferencia','2026-08-28','Pagado',15),
    ('Fiesta Privada',1700.00,'Tarjeta de Débito','2026-09-08','Pagado',16),
    ('Graduación',2600.00,'Cheque','2026-09-25','Pendiente',17),
    ('Quinceaños',2800.00,'Transferencia','2026-10-08','Pagado',18),
    ('Evento Corporativo',3100.00,'Transferencia','2026-10-30','Pagado',19),
    ('Cumpleaños',1000.00,'Efectivo','2026-11-15','Pendiente',20);


----------------------------------------------------------------------------------------------------------------------------------

CREATE TABLE Empleados(
IdEmpleados INT IDENTITY (1,1) PRIMARY KEY,
Nombre VARCHAR(50),
Apellido VARCHAR(50),
Edad INT,
DUI VARCHAR(15),
Correo VARCHAR(100),
Teléfono VARCHAR(20),
Cargo VARCHAR(50),
Salario DECIMAL(10,2)
);

INSERT INTO Empleados VALUES 
    ('Ricardo', 'Benítez', 30, '01234567-8', 'ricardo.benitez@ejemplo.com', '6123-4567', 'Coordinador', 450.00),
    ('Daniela', 'Fuentes', 27, '02345678-9', 'daniela.fuentes@ejemplo.com', '6234-5678', 'Asistente', 320.00),
    ('Cristian', 'Escobar', 35, '03456789-0', 'cristian.escobar@ejemplo.com', '6345-6789', 'Técnico', 380.00),
    ('Andrea', 'Herrera', 29, '24567890-1', 'andrea.herrera@ejemplo.com', '6256-7890', 'Diseñadora', 420.00),
    ('Roberto', 'Montoya', 41, '05678901-2', 'roberto.montoya@ejemplo.com', '6467-8901', 'Logística', 500.00),
    ('Laura', 'Rivera', 24, '26789012-3', 'laura.rivera@ejemplo.com', '6368-9012', 'Recepción', 300.00),
    ('Esteban', 'Salinas', 38, '07890123-4', 'esteban.salinas@ejemplo.com', '6577-8899', 'Operador', 360.00),
    ('Valeria', 'Castillo', 22, '28901234-5', 'valeria.castillo@ejemplo.com', '6490-1234', 'Coordinadora', 410.00),
    ('Marco', 'Torres', 34, '29012345-6', 'marco.torres@ejemplo.com', '6512-3456', 'Técnico AV', 470.00),
    ('Alberto', 'Maravilla', 45, '30123456-7', 'alberto.maravilla@ejemplo.com', '6621-2233', 'Supervisor', 620.00),
    ('Briana', 'Lozano', 31, '31234567-8', 'briana.lozano@ejemplo.com', '6732-3344', 'Marketing', 430.00),
    ('Fernando', 'Colón', 50, '32345678-9', 'fernando.colon@ejemplo.com', '6843-4455', 'Conductor', 350.00),
    ('Gabriela', 'Mejía', 28, '33456789-0', 'gabriela.mejia@ejemplo.com', '6954-5566', 'Atención Cliente', 340.00),
    ('Kevin', 'Mendoza', 26, '34567890-1', 'kevin.mendoza@ejemplo.com', '7065-6677', 'Montaje', 330.00),
    ('Melany', 'Aguilera', 23, '35678901-2', 'melany.aguilera@ejemplo.com', '7176-7788', 'Asistente', 300.00),
    ('Oscar', 'Pacheco', 39, '16789012-3', 'oscar.pacheco@ejemplo.com', '7188-8899', 'Técnico Luces', 480.00),
    ('Natalie', 'Rojas', 27, '37890123-4', 'natalie.rojas@ejemplo.com', '7287-9900', 'Coordinadora', 430.00),
    ('Samuel', 'Castillo', 21, '38901234-5', 'samuel.castillo@ejemplo.com', '7398-1011', 'Auxiliar', 280.00),
    ('Elmer', 'Carvajal', 33, '39012345-6', 'elmer.carvajal@ejemplo.com', '7409-2122', 'Almacén', 360.00),
    ('Patricio', 'Linares', 37, '20123456-7', 'patricio.linares@ejemplo.com', '7499-2233', 'Administración', 540.00);
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

SELECT * FROM Inventario;
SELECT * FROM Clientes;
SELECT * FROM Eventos;
SELECT * FROM Ingresos;
SELECT * FROM Empleados;


EXEC sp_rename 'Clientes','ClientesSaintExperiences';