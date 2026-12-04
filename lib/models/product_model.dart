/// Represents a product with a barcode, name, and price.
class ProductModel {
  final String barcode;
  final String name;
  final double price;

  ProductModel({
    required this.barcode,
    required this.name,
    required this.price,
  });

  @override
  String toString() => 'Product{barcode: $barcode, name: $name, price: $price}';
}
