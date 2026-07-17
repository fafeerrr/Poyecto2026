# Saint Experiences - Sistema de Gestión de Eventos

## Descripción del Proyecto

Sistema de gestión de eventos sociales desarrollado como Proyecto Técnico Científico (PTC) 2026 del Instituto Técnico Ricaldone. Consiste en una aplicación de escritorio en C# con conexión a base de datos SQL Server para la organización y gestión integral de eventos.

## Equipo de Desarrollo

- Mario Andrés Meléndez Maravilla (20230615)
- Isaac Alexander Ávalos Valencia (20230149)
- Adriana José Menjívar Rodríguez (20230236)
- Fernando Daniel Jiménez Castro (20240943)
- Katherine Elizabeth Leiva Rivera (20250872)
- Fernando Daniel Velado Mena (20260067)

## Docentes

- Lic. William Andrade
- Ing. Emerson González

## Tecnologías

- **Lenguaje de Programación**: C#
- **Base de Datos**: SQL Server (MS SQL)
- **Tipo de Aplicación**: Escritorio

## Estructura del Proyecto

```
proyecto2026/
├── .env                          # Variables de entorno (configuración DB)
├── README.md                     # Este archivo
├── ASESORIA_Y_PLANTEAMIENTO.txt  # Documento de asesoría y fases del proyecto
├── ANTEPROYECTO/
│   └── Anteproyecto-PTC-2026.txt # Documento del anteproyecto
├── DIAGRAMAS/
│   ├── diagrama_entidad_relacion.md # Diagrama Entidad-Relación (DER)
│   ├── diagrama_casos_uso.md     # Diagrama de Casos de Uso
│   └── diagrama_dominio.md       # Diagrama de Dominio
├── Clientes-SaintExp/            # Proyecto C# Windows Forms
│   ├── Clientes-SaintExp.sln     # Archivo de solución
│   └── Clientes-SaintExp/        # Proyecto principal
│       ├── Form1.cs              # Formulario principal
│       ├── Program.cs            # Punto de entrada
│       └── App.config            # Configuración
└── DB_SCRIPTS/
    ├── create_database.sql       # Script para crear la base de datos
    ├── databaseSaintExperiences.sql # Script completo con tablas y datos
    ├── crear_tabla_usuarios.sql  # Script para crear tabla de usuarios para login
    ├── crear_tabla_logs.sql      # Script para crear tabla de logs del sistema
    ├── insertar_500_logs.sql     # Script para insertar 500 registros de prueba en logs
    ├── vaciar_logs.sql           # Script para vaciar la tabla LogsSistema
    ├── insertar_10_eventos.sql   # Script para insertar 10 nuevos eventos
    └── consultar_todos_eventos.sql # Script para consultar todos los eventos
```

## Diagramas del Sistema

### Diagrama Entidad-Relación (DER)
- **Archivo:** `DIAGRAMAS/diagrama_entidad_relacion.md`
- **Entidades:** 7 (Usuarios, ClientesSaintExperiences, Eventos, Ingresos, Inventario, Empleados, LogsSistema)
- **Relaciones:** 3 principales (Eventos→Clientes, Ingresos→Clientes, Logs→Usuarios)
- **Formato:** Mermaid (compatible con GitHub)
- **Contenido:** Estructura completa de la base de datos con atributos y relaciones

### Diagrama de Casos de Uso
- **Archivo:** `DIAGRAMAS/diagrama_casos_uso.md`
- **Actores:** 3 (Administrador, Empleado, Cliente)
- **Casos de Uso:** 28 distribuidos en 7 módulos
- **Módulos:** Autenticación, Clientes, Eventos, Inventario, Pagos, Empleados, Reportes, Logs
- **Formato:** Mermaid (compatible con GitHub)
- **Contenido:** Matriz de permisos y descripción detallada de cada caso de uso

### Diagrama de Dominio
- **Archivo:** `DIAGRAMAS/diagrama_dominio.md`
- **Conceptos:** 7 principales del negocio
- **Reglas de Negocio:** 7 identificadas
- **Patrones de Diseño:** 4 aplicables
- **Servicios del Dominio:** 5 principales
- **Formato:** Mermaid (compatible con GitHub)
- **Contenido:** Vocabulario del problema y relaciones conceptuales

## Configuración de Base de Datos

### Variables de Entorno (.env)

```env
DB_HOST=localhost
DB_PORT=1433
DB_NAME=SaintExperiences
DB_USER=replicador
DB_PASSWORD=ptc$2026
DB_DRIVER=msql
```

### Ejecución de Scripts SQL

**Crear base de datos:**
```bash
sqlcmd -S localhost,1433 -E -i DB_SCRIPTS/create_database.sql
```

**Crear base de datos completa con tablas y datos:**
```bash
sqlcmd -S localhost,1433 -E -i DB_SCRIPTS/databaseSaintExperiences.sql
```

*Nota: Se usa autenticación de Windows (-E) ya que el usuario SQL requiere configuración adicional.*

## Estructura de la Base de Datos

### Tablas Principales

1. **Inventario**: Control de productos y equipos para alquiler
   - 37 productos (sillas, mesas, carpas, audio, iluminación, decoración)
   - Campos: IdProducto, Nombre, Descripción, StockMinimo, Stock, Precio

2. **ClientesSaintExperiences**: Registro de clientes
   - 20 clientes registrados
   - Campos: IdCliente, Nombre, Apellido, Edad, Genero, Telefono, Correo, Direccion, FechaRegistro

3. **Eventos**: Programación y gestión de eventos
   - 20 eventos programados (bodas, cumpleaños, conferencias, graduaciones)
   - Campos: IdEvento, IdCliente, TipoEvento, NombreEvento, FechaEvento, HoraEvento, Lugar, CantidadInvitados, EstadoEvento

4. **Ingresos**: Control de pagos y facturación
   - 20 registros de pagos
   - Campos: IdIngreso, Concepto, Monto, MetodoPago, FechaIngreso, EstadoPago, IdCliente

5. **Empleados**: Gestión de personal
   - 20 empleados con diferentes cargos
   - Campos: IdEmpleados, Nombre, Apellido, Edad, DUI, Correo, Teléfono, Cargo, Salario

## Progreso del Proyecto

### Estado de Fases del Proyecto

**FASE 1: CONFIGURACIÓN INICIAL DEL PROYECTO** ✅ **COMPLETADA**
- Configuración de variables de entorno (.env)
- Estructura de carpetas (DB_SCRIPTS, ANTEPROYECTO)
- Documentación inicial (README.md)
- Configuración de Git y GitHub

**FASE 2: DISEÑO E IMPLEMENTACIÓN DE BASE DE DATOS** ✅ **COMPLETADA**
- Creación de scripts SQL
- Estructura de tablas (Inventario, Clientes, Eventos, Ingresos, Empleados)
- Tabla de Usuarios para sistema de login
- Tabla de Logs del Sistema
- Ejecución exitosa en SQL Server
- Datos de prueba insertados (10 nuevos eventos)

**FASE 3: ANÁLISIS DEL ANTEPROYECTO** ✅ **COMPLETADA**
- Revisión completa del documento
- Identificación de objetivos y requerimientos
- Validación de alineación con base de datos

**FASE 4: DESARROLLO DE APLICACIÓN DE ESCRITORIO** 🔄 **EN PROGRESO**
- Herramienta seleccionada: Visual Studio (Windows Forms)
- Proyecto creado: Clientes-SaintExp
- Formulario de registro elegante implementado con GDI+:
  - Formulario sin bordes (FormBorderStyle = None)
  - Fondo dividido (Art Deco izquierda, gradiente azul derecha)
  - Tarjeta de registro con esquinas redondeadas y transparencia
  - PictureBox redondo para avatar
  - Labels con tipografía serif
  - TextBoxes sin bordes con líneas decorativas
  - Buttons planos en color azul/teal (#006699)
  - Funcionalidad para arrastrar la ventana

**FASE 5: PRUEBAS Y VALIDACIÓN** 🔄 **PENDIENTE**

**FASE 6: DOCUMENTACIÓN FINAL** 🔄 **PENDIENTE**

### ✅ Tareas Completadas

- [x] Configuración de variables de entorno (.env)
- [x] Creación de script para base de datos (create_database.sql)
- [x] Creación de script completo con tablas y datos (databaseSaintExperiences.sql)
- [x] Ejecución exitosa de scripts SQL en SQL Server
- [x] Análisis del anteproyecto PTC 2026
- [x] Creación de documento de asesoría y planificación (ASESORIA_Y_PLANTEAMIENTO.txt)
- [x] Actualización de README.md con estructura completa del proyecto

### 🔄 En Progreso

- [ ] Desarrollo de aplicación de escritorio en C#
- [ ] Implementación de módulos del sistema

### 📋 Pendiente

- [ ] Módulo de registro y gestión de clientes
- [ ] Módulo de gestión de paquetes de servicios
- [ ] Módulo de registro y programación de eventos
- [ ] Módulo de control de inventario
- [ ] Módulo de consulta de disponibilidad de recursos
- [ ] Módulo de visualización de eventos programados
- [ ] Módulo de gestión de estados de pago
- [ ] Pruebas del sistema
- [ ] Documentación final

## Objetivos del Sistema

### Objetivo General
Desarrollar un sistema informático en C# que permita gestionar de manera eficiente la organización de eventos, incluyendo el control de clientes, paquetes de servicio, inventario y programación de eventos.

### Objetivos Específicos

1. ✅ Desarrollar una base de datos que permita almacenar información de los clientes, eventos, servicios e inventario.
2. Implementar una aplicación de escritorio que facilite la gestión de paquetes, registro de los clientes y la programación de los eventos.
3. Optimizar el control del inventario para saber la disponibilidad de materiales en tiempo real.

## Alcances del Sistema

- Registro y gestión de clientes y administradores
- Gestión de paquetes de servicios
- Registro y programación de eventos
- Control de inventario (decoraciones, mobiliario y equipos)
- Consulta de disponibilidad de recursos
- Visualización de eventos programados
- Gestión de estados de pago

## Limitaciones del Sistema

- Solo aplicación de escritorio (sin aplicación móvil)
- Sin conexión en tiempo real con sistemas externos
- Sin módulos avanzados (IA o automatización compleja)
- Uso en un solo negocio (sin múltiples sucursales)
- Sin pagos en línea

## Referencias

- Anteproyecto completo: `ANTEPROYECTO/Anteproyecto-PTC-2026.txt`
- Documentación de base de datos: `DB_SCRIPTS/databaseSaintExperiences.sql`

## Notas Importantes

- El servidor SQL Server debe estar instalado y configurado localmente
- Para ejecutar scripts SQL se recomienda usar SQL Server Management Studio o sqlcmd
- El usuario 'replicador' requiere configuración de permisos en SQL Server
- Actualmente se usa autenticación de Windows para ejecutar los scripts

---
**Última actualización**: 16 de julio de 2026
