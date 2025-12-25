import 'sale_mode.dart';

class Product {
  final String name;
  final String unit; // m³, unidade, etc
  final double price;
  final List<SaleMode> saleModes;

  double quantity; // quantidade REAL (m³, unidades)

  Product({
    required this.name,
    required this.unit,
    required this.price,
    required this.saleModes,
    this.quantity = 0,
  });

  double get subtotal => quantity * price;
}
