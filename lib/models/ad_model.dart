/// Represents a notice board advertisement.
class AdModel {
  final String id;
  final String title;
  final double price;
  final String description;
  final String location;
  final List<String> imagePaths;
  final String? videoPath;
  final DateTime createdAt;
  int viewCount;

  AdModel({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.location,
    this.imagePaths = const [],
    this.videoPath,
    required this.createdAt,
    this.viewCount = 0,
  });

  AdModel copyWith({
    String? id,
    String? title,
    double? price,
    String? description,
    String? location,
    List<String>? imagePaths,
    String? videoPath,
    DateTime? createdAt,
    int? viewCount,
  }) {
    return AdModel(
      id: id ?? this.id,
      title: title ?? this.title,
      price: price ?? this.price,
      description: description ?? this.description,
      location: location ?? this.location,
      imagePaths: imagePaths ?? this.imagePaths,
      videoPath: videoPath ?? this.videoPath,
      createdAt: createdAt ?? this.createdAt,
      viewCount: viewCount ?? this.viewCount,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'price': price,
      'description': description,
      'location': location,
      'imagePaths': imagePaths,
      'videoPath': videoPath,
      'createdAt': createdAt.toIso8601String(),
      'viewCount': viewCount,
    };
  }

  factory AdModel.fromJson(Map<String, dynamic> json) {
    return AdModel(
      id: json['id'] as String,
      title: json['title'] as String,
      price: (json['price'] as num).toDouble(),
      description: json['description'] as String,
      location: json['location'] as String,
      imagePaths: (json['imagePaths'] as List<dynamic>).cast<String>(),
      videoPath: json['videoPath'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
      viewCount: json['viewCount'] as int? ?? 0,
    );
  }
}