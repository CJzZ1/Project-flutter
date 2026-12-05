import 'package:flutter/material.dart';

import '../../models/producto.dart';
import '../atoms/foto_producto.dart';
import '../atoms/insignia.dart';
import '../atoms/precio_producto.dart';

class TarjetaProducto extends StatelessWidget {
  const TarjetaProducto({
    super.key,
    required this.producto,
    required this.onAgregar,
  });

  final Producto producto;
  final VoidCallback onAgregar;

  @override
  Widget build(BuildContext context) {
    // Sin ancho fijo: el ancho lo decide quien usa la tarjeta (lista o cuadrícula).
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              FotoProducto(icono: producto.icono),
              if (producto.enOferta)
                const Positioned(
                  top: 8,
                  right: 8,
                  child: Insignia(texto: 'Oferta'),
                ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  producto.nombre,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  producto.descripcion,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    PrecioProducto(precio: producto.precio),
                    const Spacer(),
                    IconButton(
                      onPressed: onAgregar,
                      icon: const Icon(Icons.add_shopping_cart),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
