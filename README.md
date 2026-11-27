# Laboratorio Inventario SQLite

**Nombre del laboratorio:** Laboratorio Inventario SQLite  
**Nombre completo:** Cesar Mauricio Ceron Ceron  
**Asignatura:** Técnicas de Calidad de Software  
**Aplicación:** Inventario  
**Paquete Flutter:** `inventario_sqlite`  
**Entidad obligatoria:** `Producto`  
**Tabla SQLite:** `productos`  
**Base de datos:** `inventario.db`

## Objetivo

Desarrollar una aplicación móvil **Inventario** con Flutter, Dart y SQLite local, aplicando buenas prácticas de programación, organización de código, validación de datos, manejo de errores, pruebas funcionales, persistencia y documentación técnica.

## Descripción de la aplicación

Aplicación Android/iOS para administrar productos mediante CRUD:

- **Create:** registrar productos.
- **Read:** consultar todos los productos ordenados alfabéticamente.
- **Update:** editar producto existente.
- **Delete:** eliminar producto con diálogo de confirmación.

Cada `Producto` contiene:

| Campo | Tipo | Descripción |
|---|---|---|
| `id` | `INTEGER` | identificador único autoincremental |
| `nombre` | `TEXT` | nombre obligatorio |
| `descripcion` | `TEXT` | descripción opcional; si está vacía se muestra `Sin descripción` |
| `precio` | `REAL` | precio numérico `>= 0` |
| `cantidad` | `INTEGER` | cantidad entera `>= 0` |

La información se guarda localmente en SQLite y permanece disponible al cerrar completamente y volver a abrir la app, sin desinstalar ni borrar datos.

## Tecnologías

- Flutter estable. Referencia del enunciado: **3.44.8**.
- Dart. Referencia del enunciado: **3.12.2**.
- SQLite local.
- `sqflite`: `^2.4.6`.
- `path`: `^1.9.1`.
- Material Design.
- Android o iOS.

## Requisitos

- Flutter SDK estable y Dart compatible.
- Git.
- Android Studio o Visual Studio Code.
- Android SDK para Android.
- Dispositivo Android/iOS físico o emulador.
- En iOS: macOS, Xcode y CocoaPods.

## Instalación

```sh
git clone https://github.com/ceroncmcr/laboratorio-inventario-sqlite.git
cd laboratorio-inventario-sqlite
flutter pub get
```

## Ejecución

Verificar dispositivos:

```sh
flutter devices
```

Ejecutar en Android o iOS:

```sh
flutter run
```

## Análisis y pruebas

```sh
flutter analyze
flutter test
```

`flutter analyze` no debe reportar errores.

## Base de datos

`lib/database/database_helper.dart` implementa `DatabaseHelper` con patrón singleton:

```dart
DatabaseHelper.instance
```

- obtiene ruta con `getDatabasesPath()`;
- construye ruta con `join()`;
- abre DB con `openDatabase()`;
- crea `inventario.db` en primer arranque;
- crea tabla `productos` en `onCreate`;
- no borra DB al iniciar;
- usa `try/catch`;
- usa consultas parametrizadas `whereArgs`;
- no pone SQL en pantallas.

Schema:

```sql
CREATE TABLE productos (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  nombre TEXT NOT NULL,
  descripcion TEXT,
  precio REAL NOT NULL CHECK (precio >= 0),
  cantidad INTEGER NOT NULL CHECK (cantidad >= 0)
);
```

## Operaciones CRUD

| Operación | Método | Detalle |
|---|---|---|
| CREATE | `insertarProducto(Producto producto)` | convierte con `toMap`, no envía `id`, devuelve ID generado |
| READ | `obtenerProductos()` | convierte con `fromMap`, devuelve lista, `ORDER BY nombre COLLATE NOCASE ASC` |
| UPDATE | `actualizarProducto(Producto producto)` | `where: id = ?`, `whereArgs`, devuelve filas afectadas |
| DELETE | `eliminarProducto(int id)` | `where: id = ?`, `whereArgs`, devuelve filas afectadas |

## Validaciones

Mensajes exactos:

- Nombre vacío: `El nombre es obligatorio`.
- Precio no numérico: `Ingrese un precio numérico`.
- Precio negativo: `El precio no puede ser negativo`.
- Cantidad no entera: `Ingrese una cantidad entera válida`.
- Cantidad negativa: `La cantidad no puede ser negativa`.
- Descripción puede estar vacía.
- Lista vacía: `No hay productos registrados`.
- Descripción vacía en listado: `Sin descripción`.

## Interfaz

### `ListaProductosScreen`

- `AppBar` título `Inventario`.
- tarjetas `ProductoCard`.
- nombre, descripción, precio, cantidad.
- botones editar/eliminar.
- FAB `+`.
- `CircularProgressIndicator`.
- error visual + reintentar.
- mensaje lista vacía.
- refresco tras crear/editar/eliminar.
- `SnackBar` tras `Producto guardado`, `Producto actualizado`, `Producto eliminado`.
- mensajes de error DB.
- `mounted` después de operaciones asíncronas.

### `FormularioProductoScreen`

Misma pantalla para crear y editar.

Campos: nombre, descripción, precio, cantidad.  
Botón: `Guardar` o `Actualizar`.  
Validaciones y control de errores durante almacenamiento.

### `ProductoCard`

Widget reutilizable con callbacks `onEdit` y `onDelete`.

### Diálogo de eliminación

`AlertDialog` con `Cancelar` y `Eliminar`. Si se cancela, no se elimina.

## Estructura

```text
lib/
├── main.dart
├── models/
│   └── producto.dart
├── database/
│   └── database_helper.dart
├── screens/
│   ├── lista_productos_screen.dart
│   └── formulario_producto_screen.dart
├── widgets/
│   └── producto_card.dart
└── utils/
    └── producto_validator.dart
test/
android/
ios/
docs/
```

## Pruebas funcionales

Matriz P01–P16 y documentación:

- [docs/matriz_pruebas.md](docs/matriz_pruebas.md)

## Evidencias

Carpeta requerida:

- [docs/evidencias/](docs/evidencias/)

Evidencias E1–E8:

- E1 `E1_base_datos.png`
- E2 `E2_registro1.png`,`E2_registro2.png`
- E3 `E3_consulta.png`
- E4 `E4_actualizacion_antes.png`, `E4_actualizacion_despues.png`
- E5 `E5_eliminacion.png`, `E5_eliminacion2.png`
- E6 `E6_validaciones.png`, `E6_validaciones2.png`, `E6_validaciones3.png`
- E7 `E7_persistencia.png`, `E7_persistencia2.png`

## Persistencia

Procedimiento:

1. Registrar al menos 3 productos.
2. Cerrar completamente la app.
3. Retirar de apps recientes o detener ejecución.
4. Volver a abrir.
5. Verificar que productos restantes coinciden.
6. No desinstalar ni borrar datos.
