class ServiceProvider {
  final int id;
  final String name;
  final String image;
  final double rating;
  final String bio;
  final int distance;
  final bool isAvailable;
  final List<String> services;
  final int categoryId;
  final double price;

  ServiceProvider({
    required this.id,
    required this.name,
    required this.image,
    required this.rating,
    required this.bio,
    this.distance = 3,
    this.isAvailable = true,
    this.services = const ['صيانة', 'تركيب', 'إصلاح'],
    this.categoryId = 0,
    this.price = 0.0,
  });

  factory ServiceProvider.fromJson(Map<String, dynamic> json) {
    return ServiceProvider(
      id: json['Service_providerId'] ?? 0,
      name: json['name'] ?? '',
      image: json['image'] ?? '',
      rating: double.tryParse(json['evaluation']?.toString() ?? '0') ?? 0,
      bio: json['description'] ?? '',
      distance: 3,
      isAvailable: true,
      services: ['صيانة', 'تركيب', 'إصلاح'],
      categoryId: json['Service_providerId'] ?? 0,
      price: double.tryParse(json['price']?.toString() ?? '0') ?? 100.0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'Service_providerId': id,
      'name': name,
      'image': image,
      'evaluation': rating,
      'description': bio,
      'price': price,
    };
  }
}
