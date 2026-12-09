import 'package:flutter/material.dart';
import 'package:material_ui/material_ui.dart' as material_ui;
import 'package:intl/intl.dart';
import 'package:nexus2050/models/product_model.dart';
import 'package:nexus2050/services/product_service.dart';
import 'package:nexus2050/theme/app_colors.dart';

class ShowroomScreen extends StatefulWidget {
  const ShowroomScreen({super.key});
  @override
  State<ShowroomScreen> createState() => _ShowroomScreenState();
}

class _ShowroomScreenState extends State<ShowroomScreen> {
  final PageController _pageController = PageController();
  final ProductService _productService = ProductService.instance;
  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBackground,
      appBar: AppBar(
        title: const Text('Showroom'),
        centerTitle: true,
        backgroundColor: AppColors.darkSurface,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image Carousel
            const Text(
              'Featured Products',
              style: TextStyle(
                color: AppColors.neonCyan,
                fontWeight: FontWeight.bold,
                fontSize: 24,
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              height: 200,
              child: PageView(
                controller: _pageController,
                itemCount: 3,
                itemBuilder: (context, index) {
                  return Container(
                    margin: const EdgeInsets.only(right: 16),
                    width: 300,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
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
                    ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Image.network(
                        'https://picsum.photos/800/400',
                        fit: BoxFit.cover,
                        width: 300,
                        height: 200,
                      ),
                    ),
                  );
                }),
              ),
            const SizedBox(height: 30),
            // Featured Videos section
            const Text(
              'Featured Videos',
              style: TextStyle(
                color: AppColors.neonCyan,
                fontWeight: FontWeight.bold,
                fontSize: 24,
              ),
            ),
            const SizedBox(height: 20),
            // Trending Products grid
            const Text(
              'Trending Products',
              style: TextStyle(
                color: AppColors.neonCyan,
                fontWeight: FontWeight.bold,
                fontSize: 24,
              ),
            ),
            const SizedBox(height: 20),
            // Grid of products
            GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
              ),
              itemCount: _productService.products.length,
              itemBuilder: (context, index) {
                final product = _productService.products[index];
                return Card(
                  color: AppColors.darkSurface.withValues(alpha: 0.6),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: AppColors.neonCyan.withValues(alpha: 0.3),
                    width: 1,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          product.name,
                          style: const TextStyle(
                            color: AppColors.neonCyan,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'MMK ${product.price.toInt()}',
                          style: const TextStyle(
                            color: AppColors.neonCyan,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
