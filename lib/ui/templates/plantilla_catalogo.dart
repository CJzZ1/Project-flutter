import 'package:material_ui/material_ui.dart';

/// Template: el esqueleto de la página, sin datos reales.
/// Define la barra, el fondo y el margen; el cuerpo lo pone quien lo usa.
class PlantillaCatalogo extends StatelessWidget {
  const PlantillaCatalogo({
    super.key,
    required this.titulo,
    required this.cuerpo,
  });

  final String titulo;
  final Widget cuerpo;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      appBar: AppBar(title: Text(titulo)),
      body: Padding(padding: const EdgeInsets.all(16), child: cuerpo),
    );
  }
}
