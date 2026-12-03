import 'dart:ui';
import 'package:material_ui/material_ui.dart';
import 'package:nexus2050/models/ad_model.dart';
import 'package:nexus2050/services/ad_service.dart';
import 'package:nexus2050/theme/app_colors.dart';

/// Market screen with rates row and product list.
class MarketScreen extends StatefulWidget {
  const MarketScreen({super.key});

  @override
  State<MarketScreen> createState() => _MarketScreenState();
}

class _MarketScreenState extends State<MarketScreen> {
  final AdService _adService = AdService.instance;

  static const List<Map<String, dynamic>> _rates = [
    {'label': '\u100d\u101a\u102f', 'price': '2,350,000', 'change': '+0.5%'},
    {'label': '\u1014\u1030\u101c\u102d\u1019', 'price': '4,500', 'change': '-0.3%'},
    {'label': '\u102c\u1030\u101c', 'price': '130', 'change': '+0.1%'},
    {'label': 'USDT', 'price': '4,500', 'change': '-0.05%'},
  ];

  @override
  Widget build(BuildContext context) {
    final ads = _adService.getAllAds();

    return Scaffold(
      backgroundColor: AppColors.darkBackground,
      appBar: AppBar(
        title: const Text('Market Rates'),
        centerTitle: true,
        backgroundColor: AppColors.darkSurface,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            'Live Rates',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 16),
          _buildRatesRow(),
          const SizedBox(height: 24),
          Text(
            'Products',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 16),
          ads.isEmpty
              ? _buildEmptyProducts()
              : _buildProductList(ads),
        ],
      ),
    );
  }

  Widget _buildRatesRow() {
    return SizedBox(
      height: 140,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: _rates.length,
        itemBuilder: (context, index) {
          final rate = _rates[index];
          final isPositive = (rate['change'] as String).startsWith('+');
          return Padding(
            padding: const EdgeInsets.only(right: 12),
            child: _buildRateCard(
              rate['label'] as String,
              rate['price'] as String,
              rate['change'] as String,
              isPositive,
            ),
          );
        },
      ),
    );
  }

  Widget _buildRateCard(String label, String price, String change, bool isPositive) {
    final color = isPositive ? AppColors.neonCyan : AppColors.neonMagenta;

    return Container(
      width: 160,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: color.withValues(alpha: 0.3),
          width: 1,
        ),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            color.withValues(alpha: 0.05),
            AppColors.darkSurface,
          ],
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.trending_up,
                      size: 16,
                      color: color,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      label,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: AppColors.textPrimary,
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  price,
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 8),
                Text(
                  change,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: color,
                        fontWeight: FontWeight.bold,
                      ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyProducts() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.storefront_outlined,
            size: 60,
            color: AppColors.textDisabled,
          ),
          const SizedBox(height: 16),
          Text(
            'No products available',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.textSecondary,
                ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductList(List<AdModel> ads) {
    return Column(
      children: ads.map((ad) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: _buildProductCard(ad),
        );
      }).toList(),
    );
  }

  Widget _buildProductCard(AdModel ad) {
    return Card(
      margin: EdgeInsets.zero,
      elevation: 0,
      color: AppColors.darkSurface.withValues(alpha: 0.6),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            decoration: BoxDecoration(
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
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        ad.title,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              color: AppColors.neonCyan,
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                    ),
                    Text(
                      'MMK ${ad.price.toInt()}',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: AppColors.textPrimary,
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  ad.location,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
