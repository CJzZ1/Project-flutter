import 'package:catalogo_app/main.dart';
import 'package:catalogo_app/models/producto.dart';
import 'package:catalogo_app/ui/molecules/tarjeta_producto.dart';
import 'package:catalogo_app/ui/organisms/lista_productos.dart';
import 'package:catalogo_app/ui/pages/catalogo_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void phone(WidgetTester t) {
  t.view.physicalSize = const Size(400, 800);
  t.view.devicePixelRatio = 1;
  addTearDown(t.view.reset);
}

Widget conTema(Widget hijo) => MaterialApp(home: Scaffold(body: hijo));

void main() {
  testWidgets('la lista muestra encabezado y solo construye lo visible',
      (t) async {
    phone(t);
    await t.pumpWidget(const MiApp());
    expect(t.takeException(), isNull);
    expect(find.text('Productos'), findsOneWidget);
    expect(find.text('8'), findsOneWidget); // la insignia con la cantidad
    final construidas = find.byType(TarjetaProducto).evaluate().length;
    expect(construidas, greaterThan(0));
    expect(construidas, lessThan(8));
  });

  testWidgets('con 1000 productos solo se construyen unas pocas', (t) async {
    phone(t);
    final mil = List.generate(
      1000,
      (i) => Producto(
        id: i,
        nombre: 'P$i',
        descripcion: 'd',
        precio: 1,
        icono: Icons.star,
      ),
    );
    await t.pumpWidget(
      conTema(ListaProductos(productos: mil, onAgregar: (_) {})),
    );
    expect(t.takeException(), isNull);
    expect(find.byType(TarjetaProducto).evaluate().length, lessThan(20));
  });

  testWidgets('se puede llegar al último producto con scroll', (t) async {
    phone(t);
    await t.pumpWidget(const MiApp());
    await t.dragUntilVisible(
      find.text('Impresora'),
      find.byType(ListView),
      const Offset(0, -300),
    );
    expect(find.text('Impresora'), findsOneWidget);
    expect(t.takeException(), isNull);
  });

  testWidgets('la cuadrícula dibuja dos columnas sin desbordar', (t) async {
    // En las pruebas el texto usa una letra muy ancha (Ahem), por eso se
    // prueba a 500 px; en un teléfono real de 360-400 px la letra es más angosta.
    t.view.physicalSize = const Size(500, 900);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    await t.pumpWidget(const MaterialApp(home: CatalogoPage(cuadricula: true)));
    expect(t.takeException(), isNull);
    final x = find
        .byType(TarjetaProducto)
        .evaluate()
        .map((e) => (e.renderObject! as RenderBox).localToGlobal(Offset.zero).dx)
        .toSet();
    expect(x.length, 2);
  });

  testWidgets('tocar el carrito avisa con el producto', (t) async {
    phone(t);
    await t.pumpWidget(const MiApp());
    await t.tap(find.byIcon(Icons.add_shopping_cart).first);
    await t.pump();
    expect(find.text('Teclado agregado'), findsOneWidget);
  });

  testWidgets('un ListView directo en una Column falla sin Expanded',
      (t) async {
    phone(t);
    // Flutter reporta varios errores seguidos: los recogemos todos.
    final mensajes = <String>[];
    final previo = FlutterError.onError;
    FlutterError.onError = (d) => mensajes.add(d.exceptionAsString());
    addTearDown(() => FlutterError.onError = previo);

    await t.pumpWidget(
      conTema(
        Column(
          children: [
            ListView.builder(itemCount: 3, itemBuilder: (c, i) => Text('$i')),
          ],
        ),
      ),
    );
    expect(mensajes, isNotEmpty);
    expect(mensajes.join(), contains('unbounded height'));
  });
}
