import 'package:flutter/material.dart';

import '../database/database_helper.dart';
import '../models/producto.dart';
import '../utils/producto_validator.dart';

enum ProductoFormResult { saved, updated }

class FormularioProductoScreen extends StatefulWidget {
  final Producto? producto;

  const FormularioProductoScreen({super.key, this.producto});

  @override
  State<FormularioProductoScreen> createState() => _FormularioProductoScreenState();
}

class _FormularioProductoScreenState extends State<FormularioProductoScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nombreController = TextEditingController();
  final _descripcionController = TextEditingController();
  final _precioController = TextEditingController();
  final _cantidadController = TextEditingController();

  bool _isSaving = false;
  late final bool _isEditing;

  @override
  void initState() {
    super.initState();
    final producto = widget.producto;
    _isEditing = producto != null && producto.id != null;

    if (producto != null) {
      _nombreController.text = producto.nombre;
      _descripcionController.text = producto.descripcion;
      _precioController.text = producto.precio.toString();
      _cantidadController.text = producto.cantidad.toString();
    }
  }

  @override
  void dispose() {
    _nombreController.dispose();
    _descripcionController.dispose();
    _precioController.dispose();
    _cantidadController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final formState = _formKey.currentState;
    if (formState == null || !formState.validate()) {
      return;
    }

    setState(() => _isSaving = true);

    final nombre = _nombreController.text.trim();
    final descripcion = _descripcionController.text.trim();
    final precio = ProductoValidator.parsearPrecio(_precioController.text);
    final cantidad = ProductoValidator.parsearCantidad(_cantidadController.text);

    final producto = Producto(
      id: widget.producto?.id,
      nombre: nombre,
      descripcion: descripcion,
      precio: precio,
      cantidad: cantidad,
    );

    try {
      if (_isEditing) {
        final filasAfectadas = await DatabaseHelper.instance.actualizarProducto(producto);
        if (filasAfectadas == 0) {
          throw Exception('No se encontró el producto para actualizar.');
        }
      } else {
        await DatabaseHelper.instance.insertarProducto(producto);
      }

      if (!mounted) return;
      Navigator.of(context).pop(
        _isEditing ? ProductoFormResult.updated : ProductoFormResult.saved,
      );
    } catch (error) {
      if (!mounted) return;
      _showSnackBar(
        _isEditing
            ? 'No se pudo actualizar el producto. Intente nuevamente.'
            : 'No se pudo guardar el producto. Intente nuevamente.',
      );
    } finally {
      if (mounted) {
        setState(() => _isSaving = false);
      }
    }
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditing ? 'Editar producto' : 'Nuevo producto'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextFormField(
                  controller: _nombreController,
                  decoration: const InputDecoration(
                    labelText: 'Nombre',
                    border: OutlineInputBorder(),
                  ),
                  textInputAction: TextInputAction.next,
                  validator: ProductoValidator.validarNombre,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _descripcionController,
                  decoration: const InputDecoration(
                    labelText: 'Descripción',
                    border: OutlineInputBorder(),
                  ),
                  textInputAction: TextInputAction.next,
                  maxLines: 3,
                  validator: ProductoValidator.validarDescripcion,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _precioController,
                  decoration: const InputDecoration(
                    labelText: 'Precio',
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                    signed: true,
                  ),
                  textInputAction: TextInputAction.next,
                  validator: ProductoValidator.validarPrecio,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _cantidadController,
                  decoration: const InputDecoration(
                    labelText: 'Cantidad',
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: false,
                    signed: true,
                  ),
                  textInputAction: TextInputAction.done,
                  onFieldSubmitted: (_) => _save(),
                  validator: ProductoValidator.validarCantidad,
                ),
                const SizedBox(height: 20),
                FilledButton.icon(
                  onPressed: _isSaving ? null : _save,
                  icon: _isSaving
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.save),
                  label: Text(_isEditing ? 'Actualizar' : 'Guardar'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
