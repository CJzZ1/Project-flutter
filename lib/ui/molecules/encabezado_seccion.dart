import 'package:material_ui/material_ui.dart';

import '../atoms/insignia.dart';

class EncabezadoSeccion extends StatelessWidget {
  const EncabezadoSeccion({
    super.key,
    required this.titulo,
    required this.cantidad,
  });

  final String titulo;
  final int cantidad;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Text(titulo, style: tema.textTheme.titleLarge),
          const SizedBox(width: 8),
          // El mismo átomo de la clase 4, ahora con otro color.
          Insignia(texto: '$cantidad', color: tema.colorScheme.primary),
        ],
      ),
    );
  }
}
