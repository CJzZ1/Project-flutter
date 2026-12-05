import 'package:clase_04/models/producto.dart';
import 'package:clase_04/ui/atoms/atoms.dart';
import 'package:material_ui/material_ui.dart';

class TarjetaProducto extends StatelessWidget {
  const TarjetaProducto({
    super.key,
    required this.producto,
    required this.onAgregar
  });

  final Producto producto;
  final VoidCallback onAgregar;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 260,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(color: Colors.black26, blurRadius: 8, offset: Offset(0, 4)),
        ],
      ),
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
            padding: EdgeInsetsGeometry.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  producto.nombre,
                  style: Theme.of(context).textTheme.titleLarge
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 4),
                Text(producto.descripcion),
                SizedBox(height: 12),
                Row(
                  children: [
                    PrecioProducto(precio: producto.precio),
                    Spacer(),
                    IconButton(
                      onPressed: onAgregar,
                      icon: Icon(Icons.add_shopping_cart)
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
