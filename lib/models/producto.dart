import 'package:flutter/widgets.dart';

class Producto {
  final int id;
  final String nombre;
  final String descripcion;
  final double precio;
  final IconData icono; // más adelante será la URL de una imagen
  final bool enOferta;

  const Producto({
    required this.id,
    required this.nombre,
    required this.descripcion,
    required this.precio,
    required this.icono,
    this.enOferta = false,
  });
}
