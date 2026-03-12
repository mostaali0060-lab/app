import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../core/theme/AppTheme.dart';
import '../../data/models/MovieModel.dart';
import '../../data/models/SeriesModel.dart';
import '../../data/repositories/MockRepository.dart';
import '../../widgets/ContentCard.dart';
import '../../widgets/HeroSlider.dart';
import '../../widgets/SectionHeader.dart';
import '../../widgets/TelegramCard.dart';
import '../details/SeriesDetailsScreen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final MockRepository _repo = MockRepository.instance;
  bool _isLoading = true;
  String _selectedCategory = 'الكل';

  final List<String> _categories = [
    'الكل',
    'دراما',
    'أكشن',
    'كوميدي',
    'إثارة',
    'رومانسي',
    'تاريخي',
  ];

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    await _repo.loadData();
    if (mounted) setState(() => _isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
      ),
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: _isLoading ? _buildLoading() : _buildContent(),
      ),
    );
  }

  Widget _buildLoading() {
    return const Center(
      child: CircularProgressIndicator(color: AppColors.primary),
    );
  }

  Widget _buildContent() {
    return CustomScrollView(
      physics: const BouncingScrollPhysics(),
      slivers: [
        // AppBar
        _buildAppBar(),
        // المحتوى الرئيسي
        SliverToBoxAdapter(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              // HeroSlider
              HeroSlider(
                items: _repo.featured,
                onWatchNow: (item) => _navigateToContent(
                  item.contentId,
                  item.type,
                ),
              ),
              const SizedBox(height: 6),
              // التصنيفات
              _buildCategoryChips(),
              // بطاقة تيليجرام
              const TelegramCard(),
              // أقسام المحتوى
              _buildRamadanSection(),
              _buildFeaturedMoviesSection(),
              _buildMostWatchedSection(),
              _buildWatchNowExclusiveSection(),
              _buildNewMoviesSection(),
              _buildRecentlyAddedSection(),
              _buildActionSeriesSection(),
              _buildTopRatedSection(),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ],
    );
  }

  SliverAppBar _buildAppBar() {
    return SliverAppBar(
      backgroundColor: AppColors.background,
      floating: true,
      pinned: false,
      snap: true,
      elevation: 0,
      toolbarHeight: 60,
      flexibleSpace: SafeArea(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              // أيقونات اليسار
              Row(
                children: [
                  _appBarIcon(Icons.menu_rounded, () {}),
                  const SizedBox(width: 4),
                  _appBarIcon(Icons.favorite_border_rounded, () {}),
                  const SizedBox(width: 4),
                  _appBarIcon(Icons.notifications_none_rounded, () {}),
                ],
              ),
              const Spacer(),
              // الشعار
              ShaderMask(
                shaderCallback: (bounds) =>
                    AppColors.primaryGradient.createShader(bounds),
                child: const Text(
                  'سينما كلاكيت',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _appBarIcon(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          color: AppColors.card,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: AppColors.textSecondary, size: 20),
      ),
    );
  }

  Widget _buildCategoryChips() {
    return SizedBox(
      height: 48,
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        scrollDirection: Axis.horizontal,
        itemCount: _categories.length,
        itemBuilder: (_, i) {
          final cat = _categories[i];
          final isSelected = cat == _selectedCategory;
          return GestureDetector(
            onTap: () => setState(() => _selectedCategory = cat),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              margin: const EdgeInsets.only(left: 8, top: 4, bottom: 4),
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 6),
              decoration: BoxDecoration(
                gradient: isSelected ? AppColors.primaryGradient : null,
                color: isSelected ? null : AppColors.card,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: isSelected ? Colors.transparent : AppColors.cardLight,
                  width: 1,
                ),
              ),
              child: Text(
                cat,
                style: TextStyle(
                  color: isSelected ? Colors.white : AppColors.textSecondary,
                  fontSize: 13,
                  fontWeight: isSelected
                      ? FontWeight.bold
                      : FontWeight.normal,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  // ====== أقسام المحتوى ======

  Widget _buildRamadanSection() {
    final series = _repo.getRamadanSeries();
    return HorizontalSection(
      title: 'مسلسلات رمضان',
      onMorePressed: () {},
      items: series
          .map((s) => ContentCard.fromSeries(s,
              onTap: () => _navigateToSeries(s)))
          .toList(),
    );
  }

  Widget _buildFeaturedMoviesSection() {
    final movies = _repo.getFeaturedMovies();
    return HorizontalSection(
      title: 'أفلام مميزة',
      onMorePressed: () {},
      items: movies.map((m) => ContentCard.fromMovie(m)).toList(),
    );
  }

  Widget _buildMostWatchedSection() {
    final series = _repo.getMostWatched();
    return HorizontalSection(
      title: 'الأكثر مشاهدة',
      onMorePressed: () {},
      items: series
          .map((s) => ContentCard.fromSeries(s,
              onTap: () => _navigateToSeries(s)))
          .toList(),
    );
  }

  Widget _buildWatchNowExclusiveSection() {
    final all = _repo.allSeries;
    return HorizontalSection(
      title: 'WatchNow حصري',
      onMorePressed: () {},
      items: all
          .reversed
          .map((s) => ContentCard.fromSeries(s,
              onTap: () => _navigateToSeries(s)))
          .toList(),
    );
  }

  Widget _buildNewMoviesSection() {
    final movies = _repo.getNewMovies();
    final allMovies = movies.isEmpty ? _repo.allMovies : movies;
    return HorizontalSection(
      title: 'أفلام جديدة',
      onMorePressed: () {},
      items: allMovies.map((m) => ContentCard.fromMovie(m)).toList(),
    );
  }

  Widget _buildRecentlyAddedSection() {
    final all = [..._repo.allMovies, ..._repo.allSeries];
    all.shuffle();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(title: 'وصل حديثاً'),
        SizedBox(
          height: 210,
          child: ListView(
            padding: const EdgeInsets.only(right: 16, left: 6),
            scrollDirection: Axis.horizontal,
            children: all.take(5).map((item) {
              if (item is SeriesModel) {
                return ContentCard.fromSeries(
                  item,
                  onTap: () => _navigateToSeries(item),
                );
              } else if (item is MovieModel) {
                return ContentCard.fromMovie(item);
              }
              return const SizedBox.shrink();
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildActionSeriesSection() {
    final series = _repo.getActionSeries();
    final fallback = series.isEmpty ? _repo.allSeries : series;
    return HorizontalSection(
      title: 'مسلسلات أكشن',
      onMorePressed: () {},
      items: fallback
          .map((s) => ContentCard.fromSeries(s,
              onTap: () => _navigateToSeries(s)))
          .toList(),
    );
  }

  Widget _buildTopRatedSection() {
    final top = _repo.getTopRated();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(title: 'الأعلى تقييماً'),
        SizedBox(
          height: 210,
          child: ListView(
            padding: const EdgeInsets.only(right: 16, left: 6),
            scrollDirection: Axis.horizontal,
            children: top.map((item) {
              if (item is SeriesModel) {
                return ContentCard.fromSeries(
                  item,
                  onTap: () => _navigateToSeries(item),
                );
              } else if (item is MovieModel) {
                return ContentCard.fromMovie(item);
              }
              return const SizedBox.shrink();
            }).toList(),
          ),
        ),
      ],
    );
  }

  // ====== التنقل ======

  void _navigateToSeries(SeriesModel series) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => SeriesDetailsScreen(series: series),
      ),
    );
  }

  void _navigateToContent(String contentId, String type) {
    if (type == 'series') {
      final series = _repo.getSeriesById(contentId);
      if (series != null) _navigateToSeries(series);
    }
  }
}
