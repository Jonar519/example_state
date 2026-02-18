import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

/// =======================
/// APLICACIÓN PRINCIPAL
/// =======================
class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CarritoWidget(),
    );
  }
}

/// =======================
/// MODELO: PRODUCTO
/// =======================
class Producto {
  final String nombre;
  final double precio;

  Producto({required this.nombre, required this.precio});
}

/// =======================
/// LÓGICA DE NEGOCIO: CARRITO
/// =======================
class Carrito {
  final List<Producto> _productos = [];

  void agregarProducto(Producto producto) {
    _productos.add(producto);
  }

  void eliminarProducto() {
    if (_productos.isNotEmpty) {
      _productos.removeLast();
    }
  }

  int obtenerCantidad() {
    return _productos.length;
  }

  double obtenerTotal() {
    return _productos.fold(0, (total, producto) => total + producto.precio);
  }
}

/// =======================
/// WIDGET CON ESTADO
/// =======================
class CarritoWidget extends StatefulWidget {
  const CarritoWidget({Key? key}) : super(key: key);

  @override
  State<CarritoWidget> createState() => _CarritoWidgetState();
}

class _CarritoWidgetState extends State<CarritoWidget> {
  final Carrito carrito = Carrito();

  final Producto productoDemo = Producto(
    nombre: "Audífonos Gamer",
    precio: 250000,
  );

  void _agregarProducto() {
    setState(() {
      carrito.agregarProducto(productoDemo);
    });
  }

  void _eliminarProducto() {
    setState(() {
      carrito.eliminarProducto();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Carrito de Compras"),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Cantidad de productos: ${carrito.obtenerCantidad()}",
              style: const TextStyle(fontSize: 20),
            ),

            const SizedBox(height: 10),

            Text(
              "Total: \$${carrito.obtenerTotal().toStringAsFixed(0)}",
              style: const TextStyle(fontSize: 20),
            ),

            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: _agregarProducto,
              child: const Text("Agregar producto"),
            ),

            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: _eliminarProducto,
              child: const Text("Eliminar producto"),
            ),
          ],
        ),
      ),
    );
  }
}
