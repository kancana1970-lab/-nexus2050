import 'dart:ui';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nexus2050/models/ad_model.dart';
import 'package:nexus2050/screens/create_ad_screen.dart';
import 'package:nexus2050/services/ad_service.dart';
import 'package:nexus2050/theme/app_colors.dart';

/// Notice board screen showing all ads as glassmorphism cards.
class NoticeBoardScreen extends StatefulWidget {
  const NoticeBoardScreen({super.key});

  @override
  State<NoticeBoardScreen> createState() => _NoticeBoardScreenState();
}

class _NoticeBoardScreenState extends State<NoticeBoardScreen> {
  final AdService _adService = AdService.instance;

  @override
  Widget build(BuildContext context) {
    final ads = _adService.getAllAds();

    return Scaffold(
      backgroundColor: AppColors.darkBackground,
      appBar: AppBar(
        title: const Text('NEXUS 2050 Notice Board'),
        centerTitle: true,
        backgroundColor: AppColors.darkSurface,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
      ),
      body: ads.isEmpty ? _buildEmptyState() : _buildAdList(ads),
      floatingActionButton: FloatingActionButton(
        onPressed: _navigateToCreateAd,
        backgroundColor: AppColors.neonCyan,
        foregroundColor: AppColors.darkBackground,
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildAdList(List<AdModel> ads) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: ads.length,
      itemBuilder: (context, index) {
        return _buildAdCard(ads[index]);
      },
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.announcement,
            size: 80,
            color: AppColors.textDisabled,
          ),
          const SizedBox(height: 16),
          Text(
            '\u1000\u100d\u100a\u100b\u101c\u1004\u102a \u1019\u102a\u102b\u1002\u103a\u1019\u103a\u1019\u102c\u1002\u102b\u1004\u103a\u1019\u103a\u102c\u1010\u1002\u102b\u1004\u103a\u1019\u103a\u102c',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: AppColors.textSecondary,
                ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          FilledButton.icon(
            onPressed: _navigateToCreateAd,
            icon: const Icon(Icons.post_add),
            label: const Text('Post Ad'),
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.neonCyan,
              foregroundColor: AppColors.darkBackground,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAdCard(AdModel ad) {
    final priceFormatter = NumberFormat.currency(
      symbol: 'MMK ',
      decimalDigits: 0,
    );

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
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
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              color: AppColors.neonCyan,
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.neonMagenta.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(
                          color: AppColors.neonMagenta.withValues(alpha: 0.5),
                          width: 1,
                        ),
                      ),
                      child: Text(
                        '${ad.viewCount} views',
                        style: TextStyle(
                          color: AppColors.neonMagenta,
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  ad.description,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    const Icon(
                      Icons.location_on,
                      size: 18,
                      color: AppColors.textDisabled,
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        ad.location,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: AppColors.textSecondary,
                            ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    const Icon(
                      Icons.attach_money,
                      size: 18,
                      color: AppColors.textDisabled,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      priceFormatter.format(ad.price),
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppColors.textPrimary,
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Icon(
                      Icons.photo_camera,
                      size: 18,
                      color: ad.imagePaths.isNotEmpty
                          ? AppColors.neonCyan
                          : AppColors.textDisabled,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      '\ud83e\uddf7 ${ad.imagePaths.length}',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: ad.imagePaths.isNotEmpty
                                ? AppColors.neonCyan
                                : AppColors.textDisabled,
                          ),
                    ),
                    const SizedBox(width: 20),
                    Icon(
                      Icons.videocam,
                      size: 18,
                      color: ad.videoPath != null
                          ? AppColors.neonMagenta
                          : AppColors.textDisabled,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      ad.videoPath != null ? '\ud83e\udda5 Video' : '',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: ad.videoPath != null
                                ? AppColors.neonMagenta
                                : AppColors.textDisabled,
                          ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _navigateToCreateAd() async {
    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (context) => const CreateAdScreen(),
      ),
    );

    if (result == true && mounted) {
      setState(() {});
    }
  }
}
