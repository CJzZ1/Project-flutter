import 'package:clase_04/models/producto.dart';
import 'package:material_ui/material_ui.dart';

const productosDemo = [
  Producto(
    id: 1, 
    nombre: 'Teclado', 
    descripcion: 'Mecánico, retroiluminado', 
    precio: 25.50, 
    icono: Icons.keyboard,
    enOferta: true
  ),
  Producto(
    id: 2, 
    nombre: 'Mouse', 
    descripcion: 'Inalámbrico, 1600 DPI', 
    precio: 12.00, 
    icono: Icons.mouse
  ),
  Producto(
    id: 3, 
    nombre: 'Monitor', 
    descripcion: 'Full HD de 24 pulgadas', 
    precio: 150.00, 
    icono: Icons.desktop_windows,
    enOferta: true
  ),
  Producto(
    id: 4, 
    nombre: 'Monitor', 
    descripcion: 'Full HD de 24 pulgadas', 
    precio: 150.00, 
    icono: Icons.desktop_windows
  )
];
