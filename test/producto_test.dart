import 'package:flutter_test/flutter_test.dart';
import 'package:inventario_sqlite/models/producto.dart';

void main() {
  test('toMap y fromMap convierten correctamente los datos', () {
    const producto = Producto(
      id: 7,
      nombre: 'Cuaderno',
      descripcion: 'Rayado',
      precio: 3.5,
      cantidad: 25,
    );

    final map = producto.toMap();
    expect(map['id'], 7);
    expect(map['nombre'], 'Cuaderno');
    expect(map['descripcion'], 'Rayado');
    expect(map['precio'], 3.5);
    expect(map['cantidad'], 25);

    final restaurado = Producto.fromMap(map);
    expect(restaurado.id, 7);
    expect(restaurado.nombre, 'Cuaderno');
    expect(restaurado.descripcion, 'Rayado');
    expect(restaurado.precio, 3.5);
    expect(restaurado.cantidad, 25);
  });

  test('toMap no incluye id cuando es null', () {
    const producto = Producto(
      nombre: 'Lápiz',
      precio: 0.5,
      cantidad: 100,
    );

    expect(producto.toMap().containsKey('id'), isFalse);
  });

  test('fromMap acepta valores numéricos de SQLite y descripción null', () {
    final producto = Producto.fromMap({
      'id': 1,
      'nombre': 'Borrador',
      'descripcion': null,
      'precio': 1,
      'cantidad': 40.0,
    });

    expect(producto.id, 1);
    expect(producto.descripcion, '');
    expect(producto.precio, 1.0);
    expect(producto.cantidad, 40);
  });

  test('copyWith crea una copia modificada sin mutar el original', () {
    const original = Producto(
      id: 1,
      nombre: 'Regla',
      descripcion: '30 cm',
      precio: 1.2,
      cantidad: 15,
    );

    final copia = original.copyWith(nombre: 'Regla metálica', precio: 1.5);

    expect(original.nombre, 'Regla');
    expect(original.precio, 1.2);
    expect(copia.id, 1);
    expect(copia.nombre, 'Regla metálica');
    expect(copia.descripcion, '30 cm');
    expect(copia.precio, 1.5);
    expect(copia.cantidad, 15);
  });

  test('copyWith puede limpiar el id', () {
    const original = Producto(
      id: 1,
      nombre: 'Cuaderno',
      precio: 3.5,
      cantidad: 25,
    );

    expect(original.copyWith(clearId: true).id, isNull);
  });
}
