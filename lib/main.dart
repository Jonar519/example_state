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
      home: ShoppingCartWidget(),
    );
  }
}

/// =======================
/// MODELO: PRODUCTO
/// =======================
class Product {
  final String name;
  final double price;

  Product({required this.name, required this.price});
}

/// =======================
/// LÓGICA DE NEGOCIO: CARRITO
/// =======================
class ShoppingCart {
  final List<Product> _products = [];

  void addProduct(Product product) {
    _products.add(product);
  }

  void removeProduct() {
    if (_products.isNotEmpty) {
      _products.removeLast();
    }
  }

  int getQuantity() {
    return _products.length;
  }

  double getTotal() {
    return _products.fold(0, (total, product) => total + product.price);
  }
}

/// =======================
/// WIDGET CON ESTADO
/// =======================
class ShoppingCartWidget extends StatefulWidget {
  const ShoppingCartWidget({Key? key}) : super(key: key);

  @override
  State<ShoppingCartWidget> createState() => _ShoppingCartWidgetState();
}

class _ShoppingCartWidgetState extends State<ShoppingCartWidget> {
  final ShoppingCart cart = ShoppingCart();

  final Product demoProduct = Product(name: "Gaming Headphones", price: 250000);

  void _addProduct() {
    setState(() {
      cart.addProduct(demoProduct);
    });
  }

  void _removeProduct() {
    setState(() {
      cart.removeProduct();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Shopping Cart"), centerTitle: true),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Product quantity: ${cart.getQuantity()}",
              style: const TextStyle(fontSize: 20),
            ),

            const SizedBox(height: 10),

            Text(
              "Total: \$${cart.getTotal().toStringAsFixed(0)}",
              style: const TextStyle(fontSize: 20),
            ),

            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: _addProduct,
              child: const Text("Add product"),
            ),

            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: _removeProduct,
              child: const Text("Remove product"),
            ),
          ],
        ),
      ),
    );
  }
}
