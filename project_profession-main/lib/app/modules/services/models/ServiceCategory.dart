class ServiceCategory {
  final int id;
  final String c_title;
  final String c_icon;

  ServiceCategory({
    required this.id,
    required this.c_title,
    required this.c_icon,
  });

  factory ServiceCategory.fromJson(Map<String, dynamic> json) {
    return ServiceCategory(
      id: json['id'] ?? 0,
      c_title: json['c_title'] ?? '',
      c_icon: json['c_icon'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'c_title': c_title,
      'c_icon': c_icon,
    };
  }
}