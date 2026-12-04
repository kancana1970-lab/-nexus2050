import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';
import 'package:nexus2050/models/product_model.dart';
import 'package:nexus2050/services/product_service.dart';
import 'package:nexus2050/theme/app_colors.dart';

class ScannerScreen extends StatefulWidget {
  const ScannerScreen({super.key});
  @override
  State<ScannerScreen> createState() => _ScannerScreenState();
}

class _ScannerScreenState extends State<ScannerScreen> {
  MobileScannerController? _controller;
  String? _lastScannedBarcode;
  DateTime? _lastScanTime;
  final ProductService _productService = ProductService.instance;
  final List<ProductModel> _scannedItems = [];
  bool _isProcessing = false;
  @override
  void initState() {
    super.initState();
    _controller = MobileScannerController();
  }
  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }
  void _addScannedProduct(ProductModel? product) {
    if (product == null || _isProcessing) return;
    final now = DateTime.now();
    if (_lastScannedBarcode != null &&
        _lastScannedBarcode == product.barcode &&
        _lastScanTime != null &&
        now.difference(_lastScanTime!).inSeconds < 2) {
      return;
    }
    setState(() {
      _isProcessing = true;
      _lastScannedBarcode = product.barcode;
      _lastScanTime = now;
    });
    _scannedItems.add(product);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              Icon(Icons.check_circle, color: AppColors.neonCyan),
              const SizedBox(width: 8),
              Text(
                '${product.name} added - ${product.price.toStringAsFixed(0)} Ks',
                style: const TextStyle(color: AppColors.textPrimary),
              ),
            ],
          ),
          backgroundColor: AppColors.darkSurface,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          duration: const Duration(seconds: 2),
        ),
      );
    }
    Future.delayed(const Duration(milliseconds: 100), () {
      if (mounted) {
        setState(() => _isProcessing = false);
      }
    });
  }
  void _viewCartBottomSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.darkSurface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        final totalPrice = _scannedItems.fold<double>(0, (sum, item) => sum + item.price);
        return Container(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Your Cart',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: AppColors.neonCyan,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              ..._scannedItems.map((product) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(child: Text(product.name,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.textPrimary,
                      ),
                    ),
                    ),
                    Text('${product.price.toStringAsFixed(0)} Ks',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.neonCyan,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              )),
              Divider(color: AppColors.neonCyan.withValues(alpha: 0.3)),
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Total: ${_formatPrice(totalPrice)},
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: AppColors.neonCyan,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    FilledButton(
                      onPressed: () {
                        _clearCart();
                        if (mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Checkout successful!'),
                              backgroundColor: AppColors.neonCyan,
                            ),
                          );
                        }
                      },
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.neonMagenta,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24, vertical: 12),
                      ),
                      child: const Text('Checkout',
                        style: TextStyle(color: AppColors.darkBackground),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
  void _clearCart() {
    setState(() => _scannedItems.clear());
  }
  String _formatPrice(double price) {
    return NumberFormat('#,##0', 'en_US').format(price.toInt());
  }
  Widget _buildCartCard() {
    final totalPrice = _scannedItems.fold<double>(0, (sum, item) => sum + item.price);
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.darkSurface.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.neonCyan.withValues(alpha: 0.3),
          width: 1,
        ),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.neonCyan.withValues(alpha: 0.05),
            AppColors.neonMagenta.withValues(alpha: 0.03),
          ],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Cart',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: AppColors.neonCyan,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text('${_scannedItems.length} items',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text('${_formatPrice(totalPrice)},
            style: Theme.of(context).textTheme.displayMedium?.copyWith(
              color: AppColors.neonCyan,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: _viewCartBottomSheet,
            icon: const Icon(Icons.shopping_cart, color: AppColors.darkBackground),
            label: const Text('View Cart',
              style: TextStyle(color: AppColors.darkBackground, fontSize: 14)),
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.neonCyan,
              padding: const EdgeInsets.symmetric(vertical: 12),
            ),
          ),
        ],
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBackground,
      appBar: AppBar(
        title: const Text('Barcode Scanner'),
        centerTitle: true,
        backgroundColor: AppColors.darkSurface,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.list, color: AppColors.textPrimary),
            onPressed: _viewCartBottomSheet,
          ),
        ],
      ),
      body: MobileScanner(
        controller: _controller!,
        onDetect: (BarcodeCapture capture) {
          final barcode = capture.barcodes.firstOrNull;
          if (barcode != null && !_isProcessing) {
            final data = barcode.rawValue;
            if (data != null && data.isNotEmpty) {
              _addScannedProduct(_productService.lookup(data));
            }
          }
        },
      ),
      bottomNavigationBar: _buildCartCard(),
    );
  }
}
