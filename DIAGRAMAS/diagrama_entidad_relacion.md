# Diagrama Entidad-Relación (DER)
# Sistema de Gestión de Eventos - Saint Experiences

## Descripción del Diagrama

El DER muestra las relaciones entre las entidades principales del sistema de gestión de eventos.

## Entidades y Atributos

### 1. USUARIOS
- **IdUsuario** (PK) - INT, Identity
- **Usuario** - VARCHAR(50), NOT NULL
- **Contraseña** - VARCHAR(50), NOT NULL
- **Correo** - VARCHAR(100)
- **Rol** - VARCHAR(20), NOT NULL
- **FechaRegistro** - DATE, Default GETDATE()

### 2. CLIENTESSAINTEXPERIENCES
- **IdCliente** (PK) - INT, Identity
- **Nombre** - VARCHAR(50)
- **Apellido** - VARCHAR(50)
- **Edad** - INT
- **Genero** - VARCHAR(15)
- **Telefono** - VARCHAR(15)
- **Correo** - VARCHAR(50)
- **Direccion** - VARCHAR(50)
- **FechaRegistro** - DATE

### 3. EVENTOS
- **IdEvento** (PK) - INT, Identity
- **IdCliente** (FK) - INT
- **TipoEvento** - VARCHAR(50)
- **NombreEvento** - VARCHAR(100)
- **FechaEvento** - DATE
- **HoraEvento** - TIME
- **Lugar** - VARCHAR(150)
- **CantidadInvitados** - INT
- **EstadoEvento** - VARCHAR(20)

### 4. INGRESOS
- **IdIngreso** (PK) - INT, Identity
- **IdCliente** (FK) - INT
- **Concepto** - VARCHAR(100)
- **Monto** - DECIMAL(10,2)
- **MetodoPago** - VARCHAR(50)
- **FechaIngreso** - DATE
- **EstadoPago** - VARCHAR(20)

### 5. INVENTARIO
- **IdProducto** (PK) - INT, Identity
- **NombreProducto** - VARCHAR(100)
- **Cantidad** - INT
- **PrecioUnitario** - DECIMAL(10,2)
- **Categoria** - VARCHAR(50)
- **Estado** - VARCHAR(20)

### 6. EMPLEADOS
- **IdEmpleados** (PK) - INT, Identity
- **Nombre** - VARCHAR(50)
- **Apellido** - VARCHAR(50)
- **Edad** - INT
- **DUI** - VARCHAR(15)
- **Correo** - VARCHAR(100)
- **Teléfono** - VARCHAR(20)
- **Cargo** - VARCHAR(50)
- **Salario** - DECIMAL(10,2)

### 7. LOGSSISTEMA
- **IdLog** (PK) - INT, Identity
- **IdUsuario** (FK) - INT
- **Usuario** - VARCHAR(50)
- **Accion** - VARCHAR(50), NOT NULL
- **TablaAfectada** - VARCHAR(50)
- **RegistroId** - INT
- **Descripcion** - VARCHAR(500)
- **FechaHora** - DATETIME, Default GETDATE()
- **Nivel** - VARCHAR(20), Default 'INFO'
- **IP** - VARCHAR(50)

## Relaciones

### Relación 1: EVENTOS → CLIENTESSAINTEXPERIENCES
- **Tipo:** Muchos a Uno (N:1)
- **Descripción:** Un cliente puede tener múltiples eventos
- **Clave Foránea:** Eventos.IdCliente → ClientesSaintExperiences.IdCliente
- **Cardinalidad:** (0,N) eventos por cliente

### Relación 2: INGRESOS → CLIENTESSAINTEXPERIENCES
- **Tipo:** Muchos a Uno (N:1)
- **Descripción:** Un cliente puede tener múltiples registros de ingresos
- **Clave Foránea:** Ingresos.IdCliente → ClientesSaintExperiences.IdCliente
- **Cardinalidad:** (0,N) ingresos por cliente

### Relación 3: LOGSSISTEMA → USUARIOS
- **Tipo:** Muchos a Uno (N:1)
- **Descripción:** Un usuario puede generar múltiples logs
- **Clave Foránea:** LogsSistema.IdUsuario → Usuarios.IdUsuario
- **Cardinalidad:** (0,N) logs por usuario

## Diagrama en Mermaid

```mermaid
erDiagram
    USUARIOS {
        int IdUsuario PK
        string Usuario
        string Contrasena
        string Correo
        string Rol
        date FechaRegistro
    }
    
    CLIENTESSAINTEXPERIENCES {
        int IdCliente PK
        string Nombre
        string Apellido
        int Edad
        string Genero
        string Telefono
        string Correo
        string Direccion
        date FechaRegistro
    }
    
    EVENTOS {
        int IdEvento PK
        int IdCliente FK
        string TipoEvento
        string NombreEvento
        date FechaEvento
        time HoraEvento
        string Lugar
        int CantidadInvitados
        string EstadoEvento
    }
    
    INGRESOS {
        int IdIngreso PK
        int IdCliente FK
        string Concepto
        decimal Monto
        string MetodoPago
        date FechaIngreso
        string EstadoPago
    }
    
    INVENTARIO {
        int IdProducto PK
        string NombreProducto
        int Cantidad
        decimal PrecioUnitario
        string Categoria
        string Estado
    }
    
    EMPLEADOS {
        int IdEmpleados PK
        string Nombre
        string Apellido
        int Edad
        string DUI
        string Correo
        string Telefono
        string Cargo
        decimal Salario
    }
    
    LOGSSISTEMA {
        int IdLog PK
        int IdUsuario FK
        string Usuario
        string Accion
        string TablaAfectada
        int RegistroId
        string Descripcion
        datetime FechaHora
        string Nivel
        string IP
    }
    
    EVENTOS ||--o{ CLIENTESSAINTEXPERIENCES : "tiene"
    INGRESOS ||--o{ CLIENTESSAINTEXPERIENCES : "genera"
    LOGSSISTEMA ||--o{ USUARIOS : "registra"
```

## Reglas de Negocio

1. **Un cliente puede tener cero o múltiples eventos**
2. **Un evento debe estar asociado a un cliente**
3. **Un cliente puede tener cero o múltiples registros de ingresos**
4. **Un ingreso debe estar asociado a un cliente**
5. **Un usuario puede generar cero o múltiples logs del sistema**
6. **Los empleados no tienen relaciones directas con otras entidades en este modelo**
7. **El inventario es independiente de otras entidades**

## Notas de Diseño

- **PK = Primary Key (Clave Primaria)**
- **FK = Foreign Key (Clave Foránea)**
- **Identity = Auto-incremento**
- **Todas las relaciones son del tipo (0,N) a (1,1)**
- **Se usa integridad referencial para mantener la consistencia de datos**
