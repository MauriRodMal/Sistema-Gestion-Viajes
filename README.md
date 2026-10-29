# Sistema de Gestión de Viajes y Terminales

## Descripción

Sistema de gestión desarrollado en C# con ASP.NET Web Forms y SQL Server, como proyecto académico. Permite administrar compañías de transporte, terminales y viajes mediante una aplicación web.

El sistema utiliza una arquitectura en capas que separa las responsabilidades de presentación, lógica de negocio, acceso a datos y modelo, facilitando la organización y el mantenimiento del código.

## Funcionalidades

### Gestión de compañías
- Listar las compañías registradas.
- Buscar compañías.
- Registrar nuevas compañías.
- Modificar los datos de las compañías.
- Eliminar compañías, respetando las restricciones por viajes asociados.

### Gestión de terminales
- Listar las terminales registradas.
- Diferenciar terminales nacionales e internacionales.
- Registrar, modificar y eliminar terminales nacionales.
- Registrar, modificar y eliminar terminales internacionales.
- Gestionar los atributos específicos de cada tipo de terminal.
- Validar las restricciones relacionadas con los viajes asociados.

### Gestión de viajes
- Registrar viajes asociados a compañías y terminales.
- Definir la cantidad máxima de pasajeros, el precio, el andén y las fechas y horas de salida y llegada.
- Validar los datos ingresados y las fechas del viaje.
- Consultar viajes por terminal, mes y año.

## Tecnologías utilizadas

- **Lenguaje de programación:** C#
- **Framework web:** ASP.NET Web Forms
- **Plataforma:** .NET Framework 4.0
- **Base de datos:** Microsoft SQL Server
- **Acceso a datos:** ADO.NET y procedimientos almacenados
- **Entorno de desarrollo:** Visual Studio

## Arquitectura del sistema

El proyecto utiliza una arquitectura en capas, organizada de la siguiente manera:

- **Presentación:** contiene las páginas ASP.NET Web Forms (`.aspx`) y sus archivos de código asociado (`.aspx.cs`), encargados de la interfaz y la interacción con el usuario.
- **Negocio:** contiene la lógica de negocio y las validaciones de las operaciones.
- **Datos:** gestiona el acceso a SQL Server y las operaciones sobre la base de datos.
- **Modelo:** contiene las clases que representan las entidades principales del sistema, como `Compania`, `Terminal` y `Viaje`.

Esta separación permite distribuir las responsabilidades entre las distintas capas.

## Documentación del diseño

### Diagrama de arquitectura en capas

Representa la organización del sistema, las capas que lo componen, las principales clases y sus relaciones.

![Diagrama de arquitectura en capas](Documentacion/Arquitectura_en_Capas.jpg)

### Diagrama Entidad-Relación y RNE

Representa las entidades principales del sistema, sus relaciones, la especialización de terminales nacionales e internacionales y las restricciones no estructurales (RNE).

![Diagrama Entidad-Relación y RNE](Documentacion/DER_RNE.jpg)

### Esquema de tablas de la base de datos

Presenta las tablas principales y sus atributos como complemento del diseño de la base de datos.

![Esquema de tablas de la base de datos](Documentacion/Tablas-BD.PNG)

## Base de datos

El sistema utiliza una base de datos SQL Server denominada `GestionViajes`.

El repositorio incluye el archivo `DB2.sql`, correspondiente al script SQL del proyecto.

La aplicación utiliza autenticación integrada de Windows para conectarse a una instancia local de SQL Server. Para ejecutar el sistema, es necesario contar con la instancia y la base de datos configuradas correctamente.

## Requisitos

- Windows.
- Visual Studio con soporte para ASP.NET Web Forms y .NET Framework.
- Microsoft SQL Server.
- Una instancia de SQL Server con la base de datos `GestionViajes` configurada.

## Ejecución del proyecto

1. Clonar o descargar el repositorio.
2. Abrir el archivo `SitioGestionViajes.sln` con Visual Studio.
3. Configurar SQL Server y preparar la base de datos utilizando el script `DB2.sql`.
4. Verificar que la cadena de conexión de la clase `Conexion`, ubicada en la capa `Datos`, corresponda a la instancia local de SQL Server.
5. Compilar la solución.
6. Ejecutar la aplicación web desde Visual Studio.

## Estado del proyecto

Proyecto académico finalizado y probado funcionalmente en el entorno de desarrollo.

## Autor

**Mauricio Rodriguez**

GitHub: [@MauriRodMal](https://github.com/MauriRodMal)

Repositorio: [Sistema-Gestion-Viajes](https://github.com/MauriRodMal/Sistema-Gestion-Viajes)
