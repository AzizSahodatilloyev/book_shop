class AuthorsModel {
  final int id;
  final String name;
  final String biography;
  final String birthDate;
  final String? deathDate;
  final String nationality;
  final List<String> genres;
  final String website;
  final String image;
  final List<String> awards;
  final List<Books> books;

  AuthorsModel({
    required this.id,
    required this.name,
    required this.biography,
    required this.birthDate,
    this.deathDate,
    required this.nationality,
    required this.genres,
    required this.website,
    required this.image,
    required this.awards,
    required this.books,
  });

  factory AuthorsModel.fromJson(Map<String, dynamic> json) {
    return AuthorsModel(
      id: json['id'] ?? -1,
      name: json['name'] ?? '',
      biography: json['biography'] ?? '',
      birthDate: json['birthDate'] ?? '',
      deathDate: json['deathDate'],
      nationality: json['nationality'] ?? '',
      genres: List<String>.from(json['genres'] ?? []),
      website: json['website'] ?? '',
      image: json['image'] ?? '',
      awards: List<String>.from(json['awards'] ?? []),
      books: json['books'] != null
          ? List<Books>.from(json['books'].map((x) => Books.fromJson(x)))
          : [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "name": name,
      "biography": biography,
      "birth_date": birthDate,
      "death_date": deathDate,
      "nationality": nationality,
      "genres": genres,
      "website": website,
      "image": image,
      "awards": awards,
      "books": books.map((x) => x.toJson()).toList(),
    };
  }
}

class Books {
  final int id;
  final String title;
  final double price;
  final String image;

  Books({
    required this.id,
    required this.title,
    required this.price,
    required this.image,
  });

  factory Books.fromJson(Map<String, dynamic> json) {
    return Books(
      id: json['id'] ?? -1,
      title: json['title'] ?? '',
      price: json['price'] ?? 0,
      image: json['image'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {"id": id, "title": title, "price": price, "image": image};
  }
}
