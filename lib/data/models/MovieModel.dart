class MovieModel {
  final String id;
  final String title;
  final String titleEn;
  final String poster;
  final String backdrop;
  final double rating;
  final int year;
  final List<String> genre;
  final String duration;
  final bool isHD;
  final bool isNew;
  final String views;
  final String description;
  final String country;
  final String status;

  MovieModel({
    required this.id,
    required this.title,
    required this.titleEn,
    required this.poster,
    required this.backdrop,
    required this.rating,
    required this.year,
    required this.genre,
    required this.duration,
    required this.isHD,
    required this.isNew,
    required this.views,
    required this.description,
    required this.country,
    required this.status,
  });

  factory MovieModel.fromJson(Map<String, dynamic> json) {
    return MovieModel(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      titleEn: json['titleEn'] ?? '',
      poster: json['poster'] ?? '',
      backdrop: json['backdrop'] ?? '',
      rating: (json['rating'] ?? 0.0).toDouble(),
      year: json['year'] ?? 0,
      genre: List<String>.from(json['genre'] ?? []),
      duration: json['duration'] ?? '',
      isHD: json['isHD'] ?? false,
      isNew: json['isNew'] ?? false,
      views: json['views'] ?? '0',
      description: json['description'] ?? '',
      country: json['country'] ?? '',
      status: json['status'] ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'titleEn': titleEn,
        'poster': poster,
        'backdrop': backdrop,
        'rating': rating,
        'year': year,
        'genre': genre,
        'duration': duration,
        'isHD': isHD,
        'isNew': isNew,
        'views': views,
        'description': description,
        'country': country,
        'status': status,
      };
}
