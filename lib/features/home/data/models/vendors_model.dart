class VendorsModel {
  final int id;
  final String name;
  final String logo;
  final double rating;
  final int category;

  VendorsModel({
    required this.id,
    required this.name,
    required this.logo,
    required this.rating,
    required this.category,
  });

  factory VendorsModel.fromJson(Map<String, dynamic> json) {
    return VendorsModel(
      id: json['id'] ?? -1,
      name: json['name'] ?? '',
      logo: json['logo'] ?? '',
      rating: json['rating'] ?? 0,
      category: json['category'] ?? 0,
    );
  }
}
