class PiecesItem {
  final String id;
  final int categoryId;
  final String title;
  final String image;
  final String price;
  final String description;
  final String specifications;
  final String storeName;
  final String storeIcon;
  final double storeRating;

  const PiecesItem({
    required this.id,
    required this.specifications,
    required this.categoryId,
    required this.title,
    required this.image,
    required this.description,
    required this.price,
    required this.storeIcon,
    required this.storeName,
    required this.storeRating,
      
  });

  factory PiecesItem.fromJson(Map<String, dynamic> json) {
    return PiecesItem(
      id: json['id']?.toString() ?? json['title'] ?? '',
      categoryId: json['categoryId'] ?? 0,
      title: json['title'] ?? '',
      image: json['image'] ?? '',
      price: json['price']?.toString() ?? '0',
      description: json['description'] ?? '',
      specifications: json['specifications'] ?? '',
      storeName: json['storeName'] ?? 'متجر الأمل',
      storeIcon: json['storeIcon'] ?? '',
      storeRating: (json['storeRating'] ?? 0.0).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'categoryId': categoryId,
      'title': title,
      'image': image,
      'price': price,
      'description': description,
      'specifications': specifications,
      'storeName': storeName,
      'storeIcon': storeIcon,
    };
  }
}