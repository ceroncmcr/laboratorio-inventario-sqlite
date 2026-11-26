import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:inventario_sqlite/models/producto.dart';
import 'package:inventario_sqlite/screens/formulario_producto_screen.dart';

void main() {
  testWidgets('formulario nuevo valida campos antes de guardar', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: FormularioProductoScreen()),
    );

    expect(find.text('Guardar'), findsOneWidget);

    await tester.tap(find.text('Guardar'));
    await tester.pump();

    expect(find.text('El nombre es obligatorio'), findsOneWidget);
    expect(find.text('Ingrese un precio numérico'), findsOneWidget);
    expect(find.text('Ingrese una cantidad entera válida'), findsOneWidget);
  });

  testWidgets('formulario de edición precarga y muestra Actualizar', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: FormularioProductoScreen(
          producto: Producto(
            id: 1,
            nombre: 'Cuaderno',
            descripcion: 'Rayado',
            precio: 3.5,
            cantidad: 25,
          ),
        ),
      ),
    );

    expect(find.text('Actualizar'), findsOneWidget);
    expect(find.text('Cuaderno'), findsOneWidget);
    expect(find.text('Rayado'), findsOneWidget);
    expect(find.text('3.5'), findsOneWidget);
    expect(find.text('25'), findsOneWidget);
  });
}
