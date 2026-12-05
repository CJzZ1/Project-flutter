import 'package:clase_04/ui/molecules/encabezado_seccion.dart';
import 'package:material_ui/material_ui.dart';

import '../../models/producto.dart';
import '../molecules/tarjeta_producto.dart';

class ListaProductos extends StatelessWidget {
  const ListaProductos({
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
        // Un ListView dentro de una Column necesita Expanded.
        Expanded(
          child: ListView.builder(
            itemCount: productos.length,
            itemBuilder: (context, i) {
              final p = productos[i];
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: TarjetaProducto(
                  producto: p,
                  onAgregar: () => onAgregar(p),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
