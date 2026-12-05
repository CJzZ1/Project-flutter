import 'package:catalogo_app/main.dart';
import 'package:catalogo_app/ui/atoms/insignia.dart';
import 'package:catalogo_app/ui/atoms/precio_producto.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void phone(WidgetTester t) {
  t.view.physicalSize = const Size(400, 800);
  t.view.devicePixelRatio = 1;
  addTearDown(t.view.reset);
}

void main() {
  testWidgets('el catálogo muestra una tarjeta por producto', (t) async {
    phone(t);
    await t.pumpWidget(const MiApp());
    expect(t.takeException(), isNull);
    expect(find.text('Teclado'), findsOneWidget);
    expect(find.text('Mouse'), findsOneWidget);
    expect(find.text('Monitor'), findsOneWidget);
    expect(find.byType(Insignia), findsNWidgets(3)); // 2 ofertas + la del encabezado
  });

  testWidgets('el átomo del precio da formato con dos decimales', (t) async {
    phone(t);
    await t.pumpWidget(
      const MaterialApp(home: Scaffold(body: PrecioProducto(precio: 12))),
    );
    expect(find.text('\$12.00'), findsOneWidget);
  });

  testWidgets('tocar el carrito avisa con la función recibida', (t) async {
    phone(t);
    await t.pumpWidget(const MiApp());
    await t.tap(find.byIcon(Icons.add_shopping_cart).first);
    await t.pump();
    expect(find.text('Teclado agregado'), findsOneWidget);
  });
}
