import 'package:clase_04/datos/productos_demo.dart';
import 'package:clase_04/ui/molecules/molecules.dart';
import 'package:material_ui/material_ui.dart';

class CatalogoPage extends StatelessWidget {
  const CatalogoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      appBar: AppBar(title: Text('Catalogo')),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Center(
          child: Column(
            children: productosDemo.map(
              (p) => Padding(
                padding: EdgeInsets.only(bottom: 16),
                child: TarjetaProducto(
                  producto: p,
                  onAgregar: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('${p.nombre} agregado')),
                    );
                  },
                ),
              ),
            ).toList(),
          ),
        ),
      ),
    );
  }
}
