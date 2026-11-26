import 'package:flutter_test/flutter_test.dart';
import 'package:inventario_sqlite/utils/producto_validator.dart';

void main() {
  group('nombre', () {
    test('rechaza vacío y solo espacios', () {
      expect(ProductoValidator.validarNombre(''), 'El nombre es obligatorio');
      expect(ProductoValidator.validarNombre('   '), 'El nombre es obligatorio');
      expect(ProductoValidator.validarNombre(null), 'El nombre es obligatorio');
    });

    test('acepta nombre no vacío', () {
      expect(ProductoValidator.validarNombre('Cuaderno'), isNull);
    });
  });

  group('descripción', () {
    test('puede estar vacía', () {
      expect(ProductoValidator.validarDescripcion(''), isNull);
      expect(ProductoValidator.validarDescripcion(null), isNull);
    });
  });

  group('precio', () {
    test('rechaza vacío y no numérico', () {
      expect(ProductoValidator.validarPrecio(''), 'Ingrese un precio numérico');
      expect(ProductoValidator.validarPrecio('abc'), 'Ingrese un precio numérico');
      expect(ProductoValidator.validarPrecio('Infinity'), 'Ingrese un precio numérico');
      expect(ProductoValidator.validarPrecio('NaN'), 'Ingrese un precio numérico');
    });

    test('rechaza negativo', () {
      expect(ProductoValidator.validarPrecio('-5'), 'El precio no puede ser negativo');
    });

    test('acepta cero y números positivos', () {
      expect(ProductoValidator.validarPrecio('0'), isNull);
      expect(ProductoValidator.validarPrecio('3.50'), isNull);
    });
  });

  group('cantidad', () {
    test('rechaza vacío, decimal y no numérico', () {
      expect(ProductoValidator.validarCantidad(''), 'Ingrese una cantidad entera válida');
      expect(ProductoValidator.validarCantidad('2.5'), 'Ingrese una cantidad entera válida');
      expect(ProductoValidator.validarCantidad('abc'), 'Ingrese una cantidad entera válida');
    });

    test('rechaza negativo', () {
      expect(ProductoValidator.validarCantidad('-1'), 'La cantidad no puede ser negativa');
    });

    test('acepta cero y enteros positivos', () {
      expect(ProductoValidator.validarCantidad('0'), isNull);
      expect(ProductoValidator.validarCantidad('25'), isNull);
    });
  });
}
