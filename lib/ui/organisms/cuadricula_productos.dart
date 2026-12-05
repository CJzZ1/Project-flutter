import 'package:material_ui/material_ui.dart';

import '../../models/producto.dart';
import '../molecules/encabezado_seccion.dart';
import '../molecules/tarjeta_producto.dart';

class CuadriculaProductos extends StatelessWidget {
  const CuadriculaProductos({
    super.key,
    required this.productos,
    required this.onAgregar,
  });

  final List<Producto> productos;
  final ValueChanged<Producto> onAgregar;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        EncabezadoSeccion(titulo: 'Productos', cantidad: productos.length),
        Expanded(
          child: GridView.builder(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              mainAxisExtent: 290,
            ),
            itemCount: productos.length,
            itemBuilder: (context, i) {
              final p = productos[i];
              return TarjetaProducto(producto: p, onAgregar: () => onAgregar(p));
            },
          ),
        ),
      ],
    );
  }
}
