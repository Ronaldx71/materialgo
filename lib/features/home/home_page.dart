import 'package:flutter/material.dart';
import 'widgets/product_card.dart';
import '../../models/product.dart';
import '../../models/sale_mode.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int cartItems = 0;

  final List<Product> products = [
  Product(
    name: 'Areia fina',
    unit: 'm³',
    price: 120.0,
   saleModes: const [
  SaleMode(name: 'Pá', multiplier: 0.02),
  SaleMode(name: 'Lata (18L)', multiplier: 0.018),
  SaleMode(name: 'Carrinho de mão', multiplier: 0.065),
  SaleMode(name: 'Metro (1m³)', multiplier: 1),
  SaleMode(name: 'Caminhão pequeno (6m³)', multiplier: 6),
  SaleMode(name: 'Caminhão médio (12m³)', multiplier: 12),
  SaleMode(name: 'Caminhão grande (18m³)', multiplier: 18),
  SaleMode(name: 'Kg (areia seca)', multiplier: 0.000625),
],

  ),
  Product(
    name: 'Cimento CP II',
    unit: 'kg',
    price: 0.48,
    saleModes: const [],
  ),
  Product(
    name: 'Tijolo baiano',
    unit: 'unidade',
    price: 1.20,
    saleModes: const [],
  ),
];

  double get cartTotal {
    double total = 0;
    for (final product in products) {
      total += product.subtotal;
    }
    return total;
  }

  void increaseQuantity(Product product) {
    setState(() {
      product.quantity++;
      cartItems++;
    });
  }

  void decreaseQuantity(Product product) {
    if (product.quantity > 0) {
      setState(() {
        product.quantity--;
        cartItems--;
      });
    }
  }

  void selectSaleMode(Product product) {
    showModalBottomSheet(
      context: context,
      builder: (_) {
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
           children: product.saleModes.map<Widget>((mode) {
  return ListTile(
    title: Text(mode.name),
    trailing: Text(
      '+${mode.multiplier} ${product.unit}',
      style: const TextStyle(fontWeight: FontWeight.bold),
    ),
    onTap: () {
      setState(() {
        product.quantity += mode.multiplier;
        cartItems++;
      });
      Navigator.pop(context);
    },
  );
}).toList(),

          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('MaterialGo'),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text('Itens: $cartItems',
                    style: const TextStyle(fontSize: 12)),
                Text(
                  'R\$ ${cartTotal.toStringAsFixed(2)}',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            const Text('Categorias',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text('Areia • Cimento • Tijolo • Hidráulica • Elétrica'),
            const SizedBox(height: 24),
            const Text('Produtos em destaque',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            for (final product in products)
              ProductCard(
                name: product.name,
                unit: product.unit,
                quantity: product.quantity,
                subtotal: product.subtotal,
                onAdd: product.saleModes.isNotEmpty
                    ? () => selectSaleMode(product)
                    : () => increaseQuantity(product),
                onRemove: () => decreaseQuantity(product),
              ),
          ],
        ),
      ),
      floatingActionButton: cartItems > 0
          ? FloatingActionButton.extended(
              onPressed: () {},
              icon: const Icon(Icons.shopping_cart),
              label: Text(
                  'Finalizar • R\$ ${cartTotal.toStringAsFixed(2)}'),
            )
          : null,
    );
  }
}
