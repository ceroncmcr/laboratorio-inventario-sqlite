class Producto {
  final int? id;
  final String nombre;
  final String descripcion;
  final double precio;
  final int cantidad;

  const Producto({
    this.id,
    required this.nombre,
    this.descripcion = '',
    required this.precio,
    required this.cantidad,
  });

  Map<String, Object?> toMap() {
    final map = <String, Object?>{
      'nombre': nombre,
      'descripcion': descripcion,
      'precio': precio,
      'cantidad': cantidad,
    };

    final productoId = id;
    if (productoId != null) {
      map['id'] = productoId;
    }

    return map;
  }

  factory Producto.fromMap(Map<String, dynamic> map) {
    final idValue = map['id'];
    final precioValue = map['precio'];
    final cantidadValue = map['cantidad'];

    return Producto(
      id: idValue is num ? idValue.toInt() : null,
      nombre: (map['nombre'] as String?) ?? '',
      descripcion: (map['descripcion'] as String?) ?? '',
      precio: precioValue is num ? precioValue.toDouble() : 0,
      cantidad: cantidadValue is num ? cantidadValue.toInt() : 0,
    );
  }

  Producto copyWith({
    int? id,
    String? nombre,
    String? descripcion,
    double? precio,
    int? cantidad,
    bool clearId = false,
  }) {
    return Producto(
      id: clearId ? null : id ?? this.id,
      nombre: nombre ?? this.nombre,
      descripcion: descripcion ?? this.descripcion,
      precio: precio ?? this.precio,
      cantidad: cantidad ?? this.cantidad,
    );
  }
}
