import 'package:nexus2050/models/product_model.dart';

/// Singleton service that provides mock product data for barcode scanning.
class ProductService {
  ProductService._internal();
  static final ProductService instance = ProductService._internal();
  factory ProductService() => instance;

  final List<ProductModel> _products = [
    ProductModel(
      barcode: '123456',
      name: 'Fresh Milk',
      price: 1500,
    ),
    ProductModel(
      barcode: '234567',
      name: 'White Bread',
      price: 2000,
    ),
    ProductModel(
      barcode: '345678',
      name: 'Red Apple',
      price: 500,
    ),
    ProductModel(
      barcode: '456789',
      name: 'Yellow Banana',
      price: 800,
    ),
    ProductModel(
      barcode: '567890',
      name: 'White Rice',
      price: 2500,
    ),
    ProductModel(
      barcode: '678901',
      name: 'Cooking Oil',
      price: 3200,
    ),
  ];

  /// Returns an unmodifiable list of all products.
  List<ProductModel> get products => List.unmodifiable(_products);

  /// Looks up a product by its barcode.
  ProductModel? lookup(String barcode) {
    return _products.firstWhere(
      (product) => product.barcode == barcode,
      orElse: () => ProductModel(barcode: '', name: '', price: 0),
    );
  }
}
