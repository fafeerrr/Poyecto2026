# Diagrama de Casos de Uso
# Sistema de Gestión de Eventos - Saint Experiences

## Descripción del Diagrama

El diagrama de casos de uso muestra las funcionalidades que el sistema ofrece a los diferentes tipos de usuarios (actores).

## Actores

### 1. Administrador
- Usuario con permisos completos del sistema
- Puede gestionar todos los módulos
- Tiene acceso a reportes y configuración

### 2. Empleado
- Usuario con permisos limitados
- Puede gestionar eventos y clientes
- Tiene acceso a inventario básico

### 3. Cliente
- Usuario externo que contrata servicios
- Puede ver información de eventos
- Puede realizar consultas

## Casos de Uso por Módulo

### Módulo de Autenticación
- **CU-01: Iniciar Sesión**
  - Actor: Administrador, Empleado
  - Descripción: Acceso al sistema con credenciales
  - Precondición: Usuario registrado
  - Postcondición: Sesión iniciada

- **CU-02: Cerrar Sesión**
  - Actor: Administrador, Empleado
  - Descripción: Salir del sistema
  - Precondición: Sesión activa
  - Postcondición: Sesión cerrada

- **CU-03: Recuperar Contraseña**
  - Actor: Administrador, Empleado
  - Descripción: Restablecer contraseña olvidada
  - Precondición: Usuario registrado
  - Postcondición: Nueva contraseña enviada

### Módulo de Gestión de Clientes
- **CU-04: Registrar Cliente**
  - Actor: Administrador, Empleado
  - Descripción: Crear nuevo cliente en el sistema
  - Precondición: Usuario autenticado
  - Postcondición: Cliente registrado

- **CU-05: Consultar Cliente**
  - Actor: Administrador, Empleado, Cliente
  - Descripción: Buscar información de cliente
  - Precondición: Cliente existente
  - Postcondición: Información mostrada

- **CU-06: Actualizar Cliente**
  - Actor: Administrador, Empleado
  - Descripción: Modificar datos de cliente
  - Precondición: Cliente existente
  - Postcondición: Datos actualizados

- **CU-07: Eliminar Cliente**
  - Actor: Administrador
  - Descripción: Remover cliente del sistema
  - Precondición: Cliente sin eventos activos
  - Postcondición: Cliente eliminado

### Módulo de Gestión de Eventos
- **CU-08: Registrar Evento**
  - Actor: Administrador, Empleado
  - Descripción: Crear nuevo evento
  - Precondición: Cliente registrado
  - Postcondición: Evento registrado

- **CU-09: Consultar Evento**
  - Actor: Administrador, Empleado, Cliente
  - Descripción: Ver detalles de evento
  - Precondición: Evento existente
  - Postcondición: Información mostrada

- **CU-10: Actualizar Evento**
  - Actor: Administrador, Empleado
  - Descripción: Modificar datos de evento
  - Precondición: Evento existente
  - Postcondición: Datos actualizados

- **CU-11: Cancelar Evento**
  - Actor: Administrador
  - Descripción: Anular evento programado
  - Precondición: Evento no finalizado
  - Postcondición: Evento cancelado

- **CU-12: Cambiar Estado Evento**
  - Actor: Administrador, Empleado
  - Descripción: Actualizar estado del evento
  - Precondición: Evento existente
  - Postcondición: Estado actualizado

### Módulo de Gestión de Inventario
- **CU-13: Registrar Producto**
  - Actor: Administrador
  - Descripción: Agregar nuevo producto al inventario
  - Precondición: Usuario autenticado
  - Postcondición: Producto registrado

- **CU-14: Consultar Inventario**
  - Actor: Administrador, Empleado
  - Descripción: Ver stock de productos
  - Precondición: Inventario existente
  - Postcondición: Información mostrada

- **CU-15: Actualizar Stock**
  - Actor: Administrador, Empleado
  - Descripción: Modificar cantidad de producto
  - Precondición: Producto existente
  - Postcondición: Stock actualizado

- **CU-16: Eliminar Producto**
  - Actor: Administrador
  - Descripción: Remover producto del inventario
  - Precondición: Producto sin uso
  - Postcondición: Producto eliminado

### Módulo de Gestión de Pagos
- **CU-17: Registrar Pago**
  - Actor: Administrador, Empleado
  - Descripción: Crear registro de ingreso
  - Precondición: Cliente y evento existentes
  - Postcondición: Pago registrado

- **CU-18: Consultar Pagos**
  - Actor: Administrador, Empleado, Cliente
  - Descripción: Ver historial de pagos
  - Precondición: Pagos existentes
  - Postcondición: Información mostrada

- **CU-19: Actualizar Estado Pago**
  - Actor: Administrador
  - Descripción: Cambiar estado de pago
  - Precondición: Pago existente
  - Postcondición: Estado actualizado

### Módulo de Gestión de Empleados
- **CU-20: Registrar Empleado**
  - Actor: Administrador
  - Descripción: Crear nuevo empleado
  - Precondición: Usuario autenticado
  - Postcondición: Empleado registrado

- **CU-21: Consultar Empleado**
  - Actor: Administrador
  - Descripción: Ver información de empleado
  - Precondición: Empleado existente
  - Postcondición: Información mostrada

- **CU-22: Actualizar Empleado**
  - Actor: Administrador
  - Descripción: Modificar datos de empleado
  - Precondición: Empleado existente
  - Postcondición: Datos actualizados

- **CU-23: Eliminar Empleado**
  - Actor: Administrador
  - Descripción: Remover empleado del sistema
  - Precondición: Empleado sin asignaciones activas
  - Postcondición: Empleado eliminado

### Módulo de Reportes
- **CU-24: Generar Reporte Eventos**
  - Actor: Administrador
  - Descripción: Crear reporte de eventos
  - Precondición: Datos de eventos
  - Postcondición: Reporte generado

- **CU-25: Generar Reporte Ingresos**
  - Actor: Administrador
  - Descripción: Crear reporte financiero
  - Precondición: Datos de ingresos
  - Postcondición: Reporte generado

- **CU-26: Generar Reporte Inventario**
  - Actor: Administrador
  - Descripción: Crear reporte de stock
  - Precondición: Datos de inventario
  - Postcondición: Reporte generado

### Módulo de Logs del Sistema
- **CU-27: Consultar Logs**
  - Actor: Administrador
  - Descripción: Ver historial de acciones
  - Precondición: Logs existentes
  - Postcondición: Información mostrada

- **CU-28: Exportar Logs**
  - Actor: Administrador
  - Descripción: Descargar historial de logs
  - Precondición: Logs existentes
  - Postcondición: Archivo exportado

## Diagrama en Mermaid

```mermaid
useCaseDiagram
    actor "Administrador" as Admin
    actor "Empleado" as Empleado
    actor "Cliente" as Cliente
    
    package "Autenticación" {
        usecase "Iniciar Sesión" as UC1
        usecase "Cerrar Sesión" as UC2
        usecase "Recuperar Contraseña" as UC3
    }
    
    package "Gestión de Clientes" {
        usecase "Registrar Cliente" as UC4
        usecase "Consultar Cliente" as UC5
        usecase "Actualizar Cliente" as UC6
        usecase "Eliminar Cliente" as UC7
    }
    
    package "Gestión de Eventos" {
        usecase "Registrar Evento" as UC8
        usecase "Consultar Evento" as UC9
        usecase "Actualizar Evento" as UC10
        usecase "Cancelar Evento" as UC11
        usecase "Cambiar Estado Evento" as UC12
    }
    
    package "Gestión de Inventario" {
        usecase "Registrar Producto" as UC13
        usecase "Consultar Inventario" as UC14
        usecase "Actualizar Stock" as UC15
        usecase "Eliminar Producto" as UC16
    }
    
    package "Gestión de Pagos" {
        usecase "Registrar Pago" as UC17
        usecase "Consultar Pagos" as UC18
        usecase "Actualizar Estado Pago" as UC19
    }
    
    package "Gestión de Empleados" {
        usecase "Registrar Empleado" as UC20
        usecase "Consultar Empleado" as UC21
        usecase "Actualizar Empleado" as UC22
        usecase "Eliminar Empleado" as UC23
    }
    
    package "Reportes" {
        usecase "Generar Reporte Eventos" as UC24
        usecase "Generar Reporte Ingresos" as UC25
        usecase "Generar Reporte Inventario" as UC26
    }
    
    package "Logs del Sistema" {
        usecase "Consultar Logs" as UC27
        usecase "Exportar Logs" as UC28
    }
    
    Admin --> UC1
    Admin --> UC2
    Admin --> UC3
    Empleado --> UC1
    Empleado --> UC2
    Empleado --> UC3
    
    Admin --> UC4
    Admin --> UC5
    Admin --> UC6
    Admin --> UC7
    Empleado --> UC4
    Empleado --> UC5
    Empleado --> UC6
    Cliente --> UC5
    
    Admin --> UC8
    Admin --> UC9
    Admin --> UC10
    Admin --> UC11
    Admin --> UC12
    Empleado --> UC8
    Empleado --> UC9
    Empleado --> UC10
    Empleado --> UC12
    Cliente --> UC9
    
    Admin --> UC13
    Admin --> UC14
    Admin --> UC15
    Admin --> UC16
    Empleado --> UC14
    Empleado --> UC15
    
    Admin --> UC17
    Admin --> UC18
    Admin --> UC19
    Empleado --> UC17
    Empleado --> UC18
    Cliente --> UC18
    
    Admin --> UC20
    Admin --> UC21
    Admin --> UC22
    Admin --> UC23
    
    Admin --> UC24
    Admin --> UC25
    Admin --> UC26
    
    Admin --> UC27
    Admin --> UC28
```

## Matriz de Permisos

| Caso de Uso | Administrador | Empleado | Cliente |
|-------------|---------------|----------|---------|
| Iniciar Sesión | ✅ | ✅ | ❌ |
| Cerrar Sesión | ✅ | ✅ | ❌ |
| Recuperar Contraseña | ✅ | ✅ | ❌ |
| Registrar Cliente | ✅ | ✅ | ❌ |
| Consultar Cliente | ✅ | ✅ | ✅ |
| Actualizar Cliente | ✅ | ✅ | ❌ |
| Eliminar Cliente | ✅ | ❌ | ❌ |
| Registrar Evento | ✅ | ✅ | ❌ |
| Consultar Evento | ✅ | ✅ | ✅ |
| Actualizar Evento | ✅ | ✅ | ❌ |
| Cancelar Evento | ✅ | ❌ | ❌ |
| Cambiar Estado Evento | ✅ | ✅ | ❌ |
| Registrar Producto | ✅ | ❌ | ❌ |
| Consultar Inventario | ✅ | ✅ | ❌ |
| Actualizar Stock | ✅ | ✅ | ❌ |
| Eliminar Producto | ✅ | ❌ | ❌ |
| Registrar Pago | ✅ | ✅ | ❌ |
| Consultar Pagos | ✅ | ✅ | ✅ |
| Actualizar Estado Pago | ✅ | ❌ | ❌ |
| Registrar Empleado | ✅ | ❌ | ❌ |
| Consultar Empleado | ✅ | ❌ | ❌ |
| Actualizar Empleado | ✅ | ❌ | ❌ |
| Eliminar Empleado | ✅ | ❌ | ❌ |
| Generar Reportes | ✅ | ❌ | ❌ |
| Consultar Logs | ✅ | ❌ | ❌ |
| Exportar Logs | ✅ | ❌ | ❌ |

## Notas de Diseño

- **Casos de Uso Totales:** 28
- **Actores:** 3 (Administrador, Empleado, Cliente)
- **Módulos:** 7
- **El Administrador tiene acceso a todos los casos de uso**
- **El Empleado tiene acceso limitado a operaciones de gestión**
- **El Cliente solo tiene acceso a consultas de información**
