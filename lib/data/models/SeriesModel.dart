class SeasonModel {
  final int seasonNumber;
  final int episodesCount;
  final List<EpisodeModel> episodes;

  SeasonModel({
    required this.seasonNumber,
    required this.episodesCount,
    required this.episodes,
  });

  factory SeasonModel.fromJson(Map<String, dynamic> json) {
    return SeasonModel(
      seasonNumber: json['seasonNumber'] ?? 1,
      episodesCount: json['episodesCount'] ?? 0,
      episodes: (json['episodes'] as List<dynamic>?)
              ?.map((e) => EpisodeModel.fromJson(e))
              .toList() ??
          [],
    );
  }
}

class EpisodeModel {
  final int episodeNumber;
  final String title;
  final String thumbnail;
  final String duration;
  final bool isWatched;

  EpisodeModel({
    required this.episodeNumber,
    required this.title,
    required this.thumbnail,
    required this.duration,
    this.isWatched = false,
  });

  factory EpisodeModel.fromJson(Map<String, dynamic> json) {
    return EpisodeModel(
      episodeNumber: json['episodeNumber'] ?? 1,
      title: json['title'] ?? '',
      thumbnail: json['thumbnail'] ?? '',
      duration: json['duration'] ?? '',
      isWatched: json['isWatched'] ?? false,
    );
  }
}

class SeriesModel {
  final String id;
  final String title;
  final String titleEn;
  final String poster;
  final String backdrop;
  final double rating;
  final int year;
  final List<String> genre;
  final String country;
  final String status;
  final bool isHD;
  final bool isNew;
  final String views;
  final int commentsCount;
  final String description;
  final int totalSeasons;
  final List<SeasonModel> seasons;
  final List<String> similarIds;

  SeriesModel({
    required this.id,
    required this.title,
    required this.titleEn,
    required this.poster,
    required this.backdrop,
    required this.rating,
    required this.year,
    required this.genre,
    required this.country,
    required this.status,
    required this.isHD,
    required this.isNew,
    required this.views,
    required this.commentsCount,
    required this.description,
    required this.totalSeasons,
    required this.seasons,
    required this.similarIds,
  });

  factory SeriesModel.fromJson(Map<String, dynamic> json) {
    return SeriesModel(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      titleEn: json['titleEn'] ?? '',
      poster: json['poster'] ?? '',
      backdrop: json['backdrop'] ?? '',
      rating: (json['rating'] ?? 0.0).toDouble(),
      year: json['year'] ?? 0,
      genre: List<String>.from(json['genre'] ?? []),
      country: json['country'] ?? '',
      status: json['status'] ?? '',
      isHD: json['isHD'] ?? false,
      isNew: json['isNew'] ?? false,
      views: json['views'] ?? '0',
      commentsCount: json['commentsCount'] ?? 0,
      description: json['description'] ?? '',
      totalSeasons: json['totalSeasons'] ?? 1,
      seasons: (json['seasons'] as List<dynamic>?)
              ?.map((s) => SeasonModel.fromJson(s))
              .toList() ??
          [],
      similarIds: List<String>.from(json['similar'] ?? []),
    );
  }
}

class FeaturedModel {
  final String id;
  final String contentId;
  final String type;
  final String title;
  final String titleEn;
  final String subtitle;
  final String backdrop;
  final double rating;
  final String genre;
  final String description;

  FeaturedModel({
    required this.id,
    required this.contentId,
    required this.type,
    required this.title,
    required this.titleEn,
    required this.subtitle,
    required this.backdrop,
    required this.rating,
    required this.genre,
    required this.description,
  });

  factory FeaturedModel.fromJson(Map<String, dynamic> json) {
    return FeaturedModel(
      id: json['id'] ?? '',
      contentId: json['contentId'] ?? '',
      type: json['type'] ?? '',
      title: json['title'] ?? '',
      titleEn: json['titleEn'] ?? '',
      subtitle: json['subtitle'] ?? '',
      backdrop: json['backdrop'] ?? '',
      rating: (json['rating'] ?? 0.0).toDouble(),
      genre: json['genre'] ?? '',
      description: json['description'] ?? '',
    );
  }
}
