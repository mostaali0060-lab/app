import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/MovieModel.dart';
import '../models/SeriesModel.dart';

class MockRepository {
  static MockRepository? _instance;
  static MockRepository get instance => _instance ??= MockRepository._();
  MockRepository._();

  List<MovieModel> _movies = [];
  List<SeriesModel> _series = [];
  List<FeaturedModel> _featured = [];
  bool _isLoaded = false;

  Future<void> loadData() async {
    if (_isLoaded) return;
    final String jsonString =
        await rootBundle.loadString('assets/data/mock_data.json');
    final Map<String, dynamic> data = json.decode(jsonString);

    _movies = (data['movies'] as List<dynamic>)
        .map((m) => MovieModel.fromJson(m))
        .toList();

    _series = (data['series'] as List<dynamic>)
        .map((s) => SeriesModel.fromJson(s))
        .toList();

    _featured = (data['featured'] as List<dynamic>)
        .map((f) => FeaturedModel.fromJson(f))
        .toList();

    _isLoaded = true;
  }

  List<MovieModel> get allMovies => _movies;
  List<SeriesModel> get allSeries => _series;
  List<FeaturedModel> get featured => _featured;

  List<MovieModel> getMoviesByGenre(String genre) {
    if (genre == 'الكل') return _movies;
    return _movies.where((m) => m.genre.contains(genre)).toList();
  }

  List<SeriesModel> getSeriesByGenre(String genre) {
    if (genre == 'الكل') return _series;
    return _series.where((s) => s.genre.contains(genre)).toList();
  }

  SeriesModel? getSeriesById(String id) {
    try {
      return _series.firstWhere((s) => s.id == id);
    } catch (_) {
      return null;
    }
  }

  MovieModel? getMovieById(String id) {
    try {
      return _movies.firstWhere((m) => m.id == id);
    } catch (_) {
      return null;
    }
  }

  List<SeriesModel> getSimilarSeries(List<String> ids) {
    return _series.where((s) => ids.contains(s.id)).toList();
  }

  // أقسام خاصة
  List<SeriesModel> getRamadanSeries() =>
      _series.where((s) => s.genre.contains('اجتماعي')).toList();

  List<MovieModel> getFeaturedMovies() =>
      _movies.where((m) => m.rating >= 8.5).toList();

  List<SeriesModel> getMostWatched() {
    final sorted = [..._series];
    sorted.sort((a, b) => b.views.compareTo(a.views));
    return sorted;
  }

  List<MovieModel> getNewMovies() =>
      _movies.where((m) => m.isNew).toList();

  List<SeriesModel> getActionSeries() =>
      _series.where((s) => s.genre.contains('أكشن')).toList();

  List<dynamic> getTopRated() {
    final all = [..._movies, ..._series];
    all.sort((a, b) {
      double ra = a is MovieModel ? a.rating : (a as SeriesModel).rating;
      double rb = b is MovieModel ? b.rating : (b as SeriesModel).rating;
      return rb.compareTo(ra);
    });
    return all.take(6).toList();
  }

  List<dynamic> search(String query) {
    if (query.isEmpty) return [];
    final q = query.toLowerCase();
    
    final movies = _movies.where((m) => 
      m.title.toLowerCase().contains(q) || 
      m.titleEn.toLowerCase().contains(q) ||
      m.genre.any((g) => g.toLowerCase().contains(q))
    ).toList();
    
    final series = _series.where((s) => 
      s.title.toLowerCase().contains(q) || 
      s.titleEn.toLowerCase().contains(q) ||
      s.genre.any((g) => g.toLowerCase().contains(q))
    ).toList();
    
    return [...movies, ...series];
  }
}
