import 'package:nexus2050/models/ad_model.dart';

/// Singleton service that manages notice board ads.
class AdService {
  AdService._internal() {
    _ads.addAll([
      AdModel(
        id: 'ad_001',
        title: 'Modern Apartment for Rent',
        price: 500000,
        description:
            'Beautiful 2BR apartment in downtown area with city view. Fully furnished.',
        location: 'Yangon',
        imagePaths: const [],
        videoPath: null,
        createdAt: DateTime(2024, 1, 15, 10, 30),
        viewCount: 120,
      ),
      AdModel(
        id: 'ad_002',
        title: 'Brand New Motorcycle for Sale',
        price: 2800000,
        description: '2024 model Honda Wave, barely used, excellent condition.',
        location: 'Mandalay',
        imagePaths: const [],
        videoPath: null,
        createdAt: DateTime(2024, 1, 14, 14, 15),
        viewCount: 85,
      ),
      AdModel(
        id: 'ad_003',
        title: 'Office Space for Lease',
        price: 1200000,
        description:
            'Prime office space in business district. High foot traffic area.',
        location: 'Nay Pyi Taw',
        imagePaths: const [],
        videoPath: null,
        createdAt: DateTime(2024, 1, 13, 9, 0),
        viewCount: 60,
      ),
    ]);
  }

  static final AdService instance = AdService._internal();
  factory AdService() => instance;

  final List<AdModel> _ads = [];

  /// Returns an unmodifiable list of all ads (newest first).
  List<AdModel> getAllAds() => List.unmodifiable(_ads.reversed.toList());

  /// Adds a new ad to the top of the list.
  void addAd(AdModel ad) {
    _ads.insert(0, ad);
  }

  /// Deletes an ad by its ID.
  void deleteAd(String id) {
    _ads.removeWhere((ad) => ad.id == id);
  }
}