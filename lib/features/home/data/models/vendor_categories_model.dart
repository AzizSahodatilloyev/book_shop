class VendorCategoriesModel {
  final int id;
  final String name;

  VendorCategoriesModel({required this.id, required this.name});

  factory VendorCategoriesModel.fromJson(Map<String, dynamic> json) {
    return VendorCategoriesModel(
      id: json['id'] ?? -1,
      name: json['name'] ?? '',
    );
  }
}
