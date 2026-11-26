class ProductoValidator {
  ProductoValidator._();

  static const String nombreObligatorio = 'El nombre es obligatorio';
  static const String precioNumerico = 'Ingrese un precio numérico';
  static const String precioNoNegativo = 'El precio no puede ser negativo';
  static const String cantidadEntera = 'Ingrese una cantidad entera válida';
  static const String cantidadNoNegativa = 'La cantidad no puede ser negativa';

  static String? validarNombre(String? value) {
    if (value == null || value.trim().isEmpty) {
      return nombreObligatorio;
    }
    return null;
  }

  static String? validarDescripcion(String? value) {
    return null;
  }

  static String? validarPrecio(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) {
      return precioNumerico;
    }

    final parsed = double.tryParse(text);
    if (parsed == null || !parsed.isFinite) {
      return precioNumerico;
    }

    if (parsed < 0) {
      return precioNoNegativo;
    }

    return null;
  }

  static String? validarCantidad(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) {
      return cantidadEntera;
    }

    final parsed = int.tryParse(text);
    if (parsed == null) {
      return cantidadEntera;
    }

    if (parsed < 0) {
      return cantidadNoNegativa;
    }

    return null;
  }

  static double parsearPrecio(String value) {
    return double.parse(value.trim());
  }

  static int parsearCantidad(String value) {
    return int.parse(value.trim());
  }
}
