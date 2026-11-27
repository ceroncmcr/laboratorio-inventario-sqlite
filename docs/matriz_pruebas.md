# Matriz de pruebas funcionales

**Nombre completo:** Cesar Mauricio Ceron Rodriguez  
**Fecha de realización:** 2026-11-26  
**Asignatura:** Técnicas de Calidad de Software  
**Aplicación:** Inventario  
**Entidad:** `Producto`  
**Base de datos:** `inventario.db`  
**Tabla:** `productos`

## Estado

- `Aprobada`: ejecutada realmente y cumplida.
- `Fallida`: ejecutada realmente y no cumplida; se documenta comportamiento observado y causa si se identifica.
- `Pendiente`: no ejecutada todavía.

## Resultado automático previo

```text
flutter analyze
No issues found!

flutter test
All tests passed!
```

## Matriz P01–P16

| ID | Resultado obtenido | Estado | Observaciones |
|----|--------------------|--------|---------------|
| P01 | Con BD vacía se muestra mensaje `No hay productos registrados`. | Aprobada |  |
| P02 | Registro `Cuaderno`, `Rayado`, `3.50`, `25`; aparece `Producto guardado` y producto visible. | Aprobada | Evidencia E2. |
| P03 | Se muestran nombre, descripción, precio y cantidad del producto registrado. | Aprobada | Evidencia E3. |
| P04 | Cuatro productos ordenados alfabéticamente: Borrador, Cuaderno, Lápiz, Regla. | Aprobada | Ejecutada con Lápiz `0.50`, `100`; Borrador `0.75`, `40`; Regla `1.20`, `15`. |
| P05 | Cuaderno actualizado a precio `4.00`, cantidad `20`. | Aprobada | Evidencia E4 antes/después. |
| P06 | Regla eliminada al confirmar; desaparece y aparece `Producto eliminado`. | Aprobada | Evidencia E5. |
| P07 | Lápiz permanece almacenado al cancelar eliminación. | Aprobada | |
| P08 | Nombre vacío muestra `El nombre es obligatorio`. | Aprobada | Evidencia E6. |
| P09 | Precio `abc` muestra `Ingrese un precio numérico`. | Aprobada | Evidencia E6. |
| P10 | Precio `-5` muestra `El precio no puede ser negativo`. | Aprobada | Evidencia E6. |
| P11 | Cantidad `2.5` y `-1` muestran validación; no se guarda. | Aprobada | Evidencia E6. |
| P12 | Descripción vacía se guarda y muestra `Sin descripción`. | Aprobada |  |
| P13 | App se cierra completamente. | Aprobada | No se borran datos ni se desinstala. |
| P14 | Al volver a abrir se recuperan productos almacenados. | Aprobada | Evidencia E7. |
| P15 | Datos antes/después del reinicio coinciden, considerando edición y eliminación. | Aprobada | Evidencia E7 persistencia antes/después. |
| P16 | Eliminar todos, cerrar y abrir muestra mensaje de lista vacía. | Aprobada | |

## Evidencias asociadas

- E1 `E1_base_datos.png`
- E2 `E2_registro1.png`,`E2_registro2.png`
- E3 `E3_consulta.png`
- E4 `E4_actualizacion_antes.png`, `E4_actualizacion_despues.png`
- E5 `E5_eliminacion.png`, `E5_eliminacion2.png`
- E6 `E6_validaciones.png`, `E6_validaciones2.png`, `E6_validaciones3.png`
- E7 `E7_persistencia.png`, `E7_persistencia2.png`

## Procedimiento realizado

1. App ejecutada en Android o iOS real/emulador.
2. Ejecutadas P01–P16.
3. Guardar capturas reales en `docs/evidencias/`.
4. No desinstalar app ni borrar datos durante persistencia.
5. Si falla, documentar comportamiento observado y causa si se identifica.
