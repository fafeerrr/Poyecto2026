# Diagrama de Dominio
# Sistema de Gestión de Eventos - Saint Experiences

## Descripción del Diagrama

El diagrama de dominio muestra los conceptos principales del negocio y sus relaciones, representando el vocabulario del problema y las reglas del negocio.

## Conceptos del Dominio

### 1. Usuario
**Descripción:** Persona que accede al sistema con diferentes niveles de permisos.

**Atributos:**
- Identificador único
- Nombre de usuario
- Contraseña
- Correo electrónico
- Rol (Administrador, Empleado)
- Fecha de registro

**Responsabilidades:**
- Autenticarse en el sistema
- Realizar acciones según su rol
- Generar logs de auditoría

### 2. Cliente
**Descripción:** Persona o entidad que contrata los servicios de organización de eventos.

**Atributos:**
- Identificador único
- Nombre completo
- Información de contacto
- Dirección
- Fecha de registro

**Responsabilidades:**
- Contratar servicios de eventos
- Realizar pagos
- Consultar información de sus eventos

### 3. Evento
**Descripción:** Ocurrencia programada que requiere organización y recursos.

**Atributos:**
- Identificador único
- Tipo (Boda, Cumpleaños, Conferencia, etc.)
- Nombre descriptivo
- Fecha y hora programada
- Ubicación
- Cantidad de invitados
- Estado actual

**Responsabilidades:**
- Mantener información de programación
- Gestionar estado del evento
- Relacionarse con cliente y recursos

### 4. Servicio
**Descripción:** Recurso o producto que se ofrece para la realización de eventos.

**Atributos:**
- Identificador único
- Nombre del servicio
- Categoría
- Precio unitario
- Cantidad disponible
- Estado

**Responsabilidades:**
- Mantener inventario
- Asignarse a eventos
- Controlar disponibilidad

### 5. Pago
**Descripción:** Transacción financiera relacionada con un evento o servicio.

**Atributos:**
- Identificador único
- Concepto del pago
- Monto
- Método de pago
- Fecha
- Estado

**Responsabilidades:**
- Registrar transacciones
- Controlar estado de pagos
- Relacionarse con cliente

### 6. Empleado
**Descripción:** Persona que trabaja en la organización de eventos.

**Atributos:**
- Identificador único
- Nombre completo
- Información de contacto
- Cargo
- Salario

**Responsabilidades:**
- Gestionar eventos
- Atender clientes
- Controlar recursos

### 7. LogAuditoria
**Descripción:** Registro de acciones realizadas en el sistema.

**Atributos:**
- Identificador único
- Usuario que realizó la acción
- Tipo de acción
- Entidad afectada
- Fecha y hora
- Nivel de importancia

**Responsabilidades:**
- Registrar todas las acciones
- Mantener trazabilidad
- Facilitar auditoría

## Relaciones del Dominio

### Relación: Cliente - Evento
- **Tipo:** Agregación (1 a N)
- **Descripción:** Un cliente puede tener múltiples eventos
- **Cardinalidad:** Cliente (1) → Eventos (0..N)
- **Semántica:** "Un cliente contrata múltiples eventos"

### Relación: Evento - Servicio
- **Tipo:** Asociación (N a M)
- **Descripción:** Un evento puede requerir múltiples servicios
- **Cardinalidad:** Evento (1) → Servicios (0..N)
- **Semántica:** "Un evento utiliza múltiples servicios"

### Relación: Cliente - Pago
- **Tipo:** Composición (1 a N)
- **Descripción:** Un cliente realiza múltiples pagos
- **Cardinalidad:** Cliente (1) → Pagos (0..N)
- **Semántica:** "Un cliente realiza múltiples pagos"

### Relación: Usuario - LogAuditoria
- **Tipo:** Composición (1 a N)
- **Descripción:** Un usuario genera múltiples logs
- **Cardinalidad:** Usuario (1) → Logs (0..N)
- **Semántica:** "Un usuario genera múltiples registros de auditoría"

### Relación: Empleado - Evento
- **Tipo:** Asociación (1 a N)
- **Descripción:** Un empleado puede gestionar múltiples eventos
- **Cardinalidad:** Empleado (1) → Eventos (0..N)
- **Semántica:** "Un empleado gestiona múltiples eventos"

## Reglas del Negocio

### RN-01: Unicidad de Eventos
- **Descripción:** No pueden existir dos eventos con el mismo nombre, fecha y lugar
- **Validación:** Verificar duplicados antes de registrar evento

### RN-02: Disponibilidad de Servicios
- **Descripción:** No se puede asignar un servicio si no hay suficiente stock
- **Validación:** Verificar disponibilidad antes de asignar servicio

### RN-03: Estados de Evento
- **Descripción:** Los eventos deben seguir un flujo de estados lógico
- **Flujo:** Programado → Confirmado → En Preparación → En Curso → Finalizado → Cancelado
- **Validación:** No permitir saltos de estado inválidos

### RN-04: Pagos Pendientes
- **Descripción:** Un evento no puede finalizar si tiene pagos pendientes
- **Validación:** Verificar estado de pagos antes de finalizar evento

### RN-05: Eliminación de Clientes
- **Descripción:** No se puede eliminar un cliente con eventos activos
- **Validación:** Verificar que no tenga eventos en curso antes de eliminar

### RN-06: Roles de Usuarios
- **Descripción:** Solo los administradores pueden realizar ciertas acciones críticas
- **Validación:** Verificar rol antes de permitir acciones sensibles

### RN-07: Integridad de Logs
- **Descripción:** Todas las acciones críticas deben generar logs de auditoría
- **Validación:** Sistema debe registrar automáticamente acciones importantes

## Diagrama en Mermaid

```mermaid
classDiagram
    class Usuario {
        +int IdUsuario
        +string Usuario
        +string Contrasena
        +string Correo
        +string Rol
        +date FechaRegistro
        +autenticar()
        +cerrarSesion()
        +generarLog()
    }
    
    class Cliente {
        +int IdCliente
        +string Nombre
        +string Apellido
        +string Telefono
        +string Correo
        +string Direccion
        +date FechaRegistro
        +contratarEvento()
        +realizarPago()
        +consultarEventos()
    }
    
    class Evento {
        +int IdEvento
        +string TipoEvento
        +string NombreEvento
        +date FechaEvento
        +time HoraEvento
        +string Lugar
        +int CantidadInvitados
        +string EstadoEvento
        +actualizarEstado()
        +asignarServicios()
        +verificarDisponibilidad()
    }
    
    class Servicio {
        +int IdProducto
        +string NombreProducto
        +int Cantidad
        +decimal PrecioUnitario
        +string Categoria
        +string Estado
        +verificarStock()
        +actualizarCantidad()
        +asignarAEvento()
    }
    
    class Pago {
        +int IdIngreso
        +string Concepto
        +decimal Monto
        +string MetodoPago
        +date FechaIngreso
        +string EstadoPago
        +actualizarEstado()
        +registrarTransaccion()
    }
    
    class Empleado {
        +int IdEmpleados
        +string Nombre
        +string Apellido
        +string Cargo
        +decimal Salario
        +gestionarEvento()
        +atenderCliente()
        +controlarInventario()
    }
    
    class LogAuditoria {
        +int IdLog
        +string Accion
        +string TablaAfectada
        +datetime FechaHora
        +string Nivel
        +registrarAccion()
        +consultarHistorial()
    }
    
    Cliente "1" --> "0..*" Evento : contrata
    Evento "1" --> "0..*" Servicio : utiliza
    Cliente "1" --> "0..*" Pago : realiza
    Usuario "1" --> "0..*" LogAuditoria : genera
    Empleado "1" --> "0..*" Evento : gestiona
```

## Patrones de Diseño Identificados

### 1. Patrón Singleton (Usuario Activo)
- **Descripción:** Mantener una única instancia del usuario autenticado
- **Aplicación:** Control de sesión y permisos

### 2. Patrón Factory (Eventos)
- **Descripción:** Crear diferentes tipos de eventos según la categoría
- **Aplicación:** Generación de eventos específicos (Boda, Conferencia, etc.)

### 3. Patrón Observer (Logs)
- **Descripción:** Notificar cambios importantes para auditoría
- **Aplicación:** Registro automático de acciones críticas

### 4. Patrón Strategy (Estados de Evento)
- **Descripción:** Diferentes comportamientos según el estado del evento
- **Aplicación:** Gestión de transiciones de estado

## Servicios del Dominio

### Servicio de Gestión de Clientes
- **Responsabilidad:** Coordinar operaciones relacionadas con clientes
- **Operaciones:** Registrar, actualizar, eliminar, consultar clientes

### Servicio de Gestión de Eventos
- **Responsabilidad:** Coordinar el ciclo de vida de eventos
- **Operaciones:** Crear, programar, cancelar, finalizar eventos

### Servicio de Gestión de Inventario
- **Responsabilidad:** Controlar disponibilidad de recursos
- **Operaciones:** Registrar stock, verificar disponibilidad, asignar servicios

### Servicio de Gestión de Pagos
- **Responsabilidad:** Administrar transacciones financieras
- **Operaciones:** Registrar pagos, actualizar estados, generar reportes

### Servicio de Auditoría
- **Responsabilidad:** Mantener registro de acciones del sistema
- **Operaciones:** Registrar logs, consultar historial, exportar datos

## Notas de Diseño

- **Total de Conceptos:** 7 entidades principales
- **Total de Relaciones:** 5 relaciones principales
- **Total de Reglas de Negocio:** 7 reglas identificadas
- **Patrones de Diseño:** 4 patrones aplicables
- **Servicios del Dominio:** 5 servicios principales
- **El dominio está centrado en la gestión de eventos como concepto principal**
- **Todos los conceptos giran alrededor de la organización y ejecución de eventos**
