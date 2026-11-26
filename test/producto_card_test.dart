import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:inventario_sqlite/models/producto.dart';
import 'package:inventario_sqlite/widgets/producto_card.dart';

void main() {
  testWidgets('ProductoCard muestra datos y acciones', (tester) async {
    var editPressed = false;
    var deletePressed = false;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ProductoCard(
            producto: const Producto(
              id: 1,
              nombre: 'Cuaderno',
              descripcion: 'Rayado',
              precio: 3.5,
              cantidad: 25,
            ),
            onEdit: () => editPressed = true,
            onDelete: () => deletePressed = true,
          ),
        ),
      ),
    );

    expect(find.text('Cuaderno'), findsOneWidget);
    expect(find.text('Descripción: Rayado'), findsOneWidget);
    expect(find.text('Precio: 3.50'), findsOneWidget);
    expect(find.text('Cantidad: 25'), findsOneWidget);
    expect(find.text('Editar'), findsOneWidget);
    expect(find.text('Eliminar'), findsOneWidget);

    await tester.tap(find.text('Editar'));
    await tester.tap(find.text('Eliminar'));
    expect(editPressed, isTrue);
    expect(deletePressed, isTrue);
  });

  testWidgets('ProductoCard muestra Sin descripción', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ProductoCard(
            producto: const Producto(
              id: 1,
              nombre: 'Lápiz',
              descripcion: '',
              precio: 0.5,
              cantidad: 100,
            ),
            onEdit: () {},
            onDelete: () {},
          ),
        ),
      ),
    );

    expect(find.text('Descripción: Sin descripción'), findsOneWidget);
  });
}
