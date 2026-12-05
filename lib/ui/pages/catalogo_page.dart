import 'package:flutter/material.dart';

import '../../datos/productos_demo.dart';
import '../../models/producto.dart';
import '../organisms/cuadricula_productos.dart';
import '../organisms/lista_productos.dart';
import '../templates/plantilla_catalogo.dart';

/// Página: el template con datos reales.
class CatalogoPage extends StatelessWidget {
  const CatalogoPage({super.key, this.cuadricula = false});

  final bool cuadricula;

  @override
  Widget build(BuildContext context) {
    void agregar(Producto p) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${p.nombre} agregado')),
      );
    }

    return PlantillaCatalogo(
      titulo: 'Catálogo',
      cuerpo: cuadricula
          ? CuadriculaProductos(productos: productosDemo, onAgregar: agregar)
          : ListaProductos(productos: productosDemo, onAgregar: agregar),
    );
  }
}
