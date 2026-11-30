# Telemusica – Gestión de Canciones

Aplicación de escritorio en Java Swing (FlatLaf) con MySQL/MariaDB para administrar
canciones, sus versiones y los artistas que las interpretan.

## Funciones
- CRUD de **canciones** (nuevo, registrar, editar, borrar) con búsqueda por título/autor, género y artista.
- CRUD de **versiones** (agregar, actualizar, eliminar).
- CRUD de **intérpretes** (agregar, actualizar, eliminar) con rol principal/colaborador.
- Cascada entre tablas: canción → versiones → intérpretes.
- Todas las altas/bajas/cambios se hacen con procedimientos almacenados; los intérpretes se consultan con la vista `vista_interpretaciones`.

## Requisitos
- JDK 21, NetBeans
- MySQL o MariaDB (XAMPP) en `localhost:3306`, usuario `root` sin contraseña
- Librerías (agregarlas en Propiedades → Libraries): `flatlaf-3.5.4.jar` y `mysql-connector-j` (o `mysql-connector-java`)

## Instalación
1. En phpMyAdmin crea la base `telemusica` e importa en orden:
   1. `sql/01_telemusica_tablas_datos.sql`

2. Abre el proyecto en NetBeans, agrega las librerías y ejecuta `FTelemusica`.

## Estructura
- `src/FTelemusica.java` – formulario principal
- `src/Conexion2.java` – conexión y utilidades JDBC
- `sql/` – tablas y datos (los procedimientos y la vista ya están en el servidor)
- `capturas/` – capturas del programa funcionando
