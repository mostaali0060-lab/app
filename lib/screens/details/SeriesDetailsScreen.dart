import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../core/theme/AppTheme.dart';
import '../../data/models/SeriesModel.dart';
import '../../data/repositories/MockRepository.dart';
import '../../widgets/ContentCard.dart';
import '../../widgets/EpisodeCard.dart';

class SeriesDetailsScreen extends StatefulWidget {
  final SeriesModel series;

  const SeriesDetailsScreen({super.key, required this.series});

  @override
  State<SeriesDetailsScreen> createState() => _SeriesDetailsScreenState();
}

class _SeriesDetailsScreenState extends State<SeriesDetailsScreen> {
  int _selectedSeasonIndex = 0;
  final MockRepository _repo = MockRepository.instance;

  SeriesModel get series => widget.series;

  SeasonModel get currentSeason =>
      series.seasons.isNotEmpty
          ? series.seasons[_selectedSeasonIndex]
          : SeasonModel(seasonNumber: 1, episodesCount: 10, episodes: []);

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
      ),
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            _buildHeader(),
            SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  _buildInfoSection(),
                  _buildStorySection(),
                  _buildSeasonsAndEpisodes(),
                  _buildSimilarSection(),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ====== الهيدر العلوي ======
  Widget _buildHeader() {
    return SliverAppBar(
      backgroundColor: AppColors.background,
      expandedHeight: 0,
      pinned: true,
      elevation: 0,
      automaticallyImplyLeading: false,
      flexibleSpace: SafeArea(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              // زر الرجوع
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: AppColors.card,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.arrow_forward_ios_rounded,
                    color: AppColors.textSecondary,
                    size: 18,
                  ),
                ),
              ),
              const Spacer(),
              // الأيقونات في اليمين
              Row(
                children: [
                  _headerIcon(Icons.share_outlined, () {}),
                  const SizedBox(width: 6),
                  _headerIcon(Icons.favorite_border_rounded, () {}),
                  const SizedBox(width: 6),
                  _headerIcon(Icons.notifications_none_rounded, () {}),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _headerIcon(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Icon(icon, color: AppColors.textSecondary, size: 22),
    );
  }

  // ====== قسم المعلومات العليا ======
  Widget _buildInfoSection() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // البوستر
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: CachedNetworkImage(
              imageUrl: series.poster,
              width: 110,
              height: 155,
              fit: BoxFit.cover,
              placeholder: (_, __) =>
                  Container(color: AppColors.card, width: 110, height: 155),
              errorWidget: (_, __, ___) => Container(
                color: AppColors.card,
                width: 110,
                height: 155,
                child: const Icon(Icons.movie, color: AppColors.textHint),
              ),
            ),
          ),
          const SizedBox(width: 14),
          // المعلومات النصية
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                // الاسم العربي
                Text(
                  series.title,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.right,
                ),
                // الاسم الإنجليزي
                Text(
                  series.titleEn,
                  style: const TextStyle(
                    color: AppColors.textHint,
                    fontSize: 12,
                  ),
                  textAlign: TextAlign.right,
                ),
                const SizedBox(height: 8),
                // السنة والبلد
                Text(
                  '${series.country} • ${series.year}',
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 12,
                  ),
                  textAlign: TextAlign.right,
                ),
                const SizedBox(height: 10),
                // التصنيفات
                Wrap(
                  alignment: WrapAlignment.end,
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    _statusChip(),
                    ...series.genre.map((g) => _genreChip(g)),
                  ],
                ),
                const SizedBox(height: 10),
                // التقييم
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      series.rating.toStringAsFixed(1),
                      style: const TextStyle(
                        color: AppColors.gold,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(width: 4),
                    const Icon(Icons.star_rounded,
                        color: AppColors.gold, size: 22),
                  ],
                ),
                const SizedBox(height: 10),
                // المشاهدات والتعليقات
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    _statChip(
                        '${series.commentsCount} تعليق',
                        Icons.comment_outlined),
                    const SizedBox(width: 10),
                    _statChip(series.views, Icons.remove_red_eye_outlined),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _statusChip() {
    final isOngoing = series.status == 'جاري العرض';
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: isOngoing
            ? AppColors.success.withOpacity(0.2)
            : AppColors.cardLight,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isOngoing ? AppColors.success : AppColors.cardLight,
        ),
      ),
      child: Text(
        series.status,
        style: TextStyle(
          color: isOngoing ? AppColors.success : AppColors.textSecondary,
          fontSize: 11,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _genreChip(String genre) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        genre,
        style: const TextStyle(
          color: AppColors.textSecondary,
          fontSize: 11,
        ),
      ),
    );
  }

  Widget _statChip(String value, IconData icon) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            value,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 11,
            ),
          ),
          const SizedBox(width: 4),
          Icon(icon, color: AppColors.primary, size: 14),
        ],
      ),
    );
  }

  // ====== القصة ======
  Widget _buildStorySection() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // عنوان القسم
          _sectionTitle('القصة'),
          const SizedBox(height: 10),
          Text(
            series.description,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 14,
              height: 1.8,
            ),
            textAlign: TextAlign.right,
          ),
        ],
      ),
    );
  }

  // ====== المواسم والحلقات ======
  Widget _buildSeasonsAndEpisodes() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          _sectionTitle('المواسم والحلقات'),
          const SizedBox(height: 12),
          // Dropdown الموسم
          if (series.seasons.isNotEmpty)
            SeasonDropdown(
              seasons: series.seasons,
              selectedIndex: _selectedSeasonIndex,
              onChanged: (i) => setState(() => _selectedSeasonIndex = i),
            ),
          const SizedBox(height: 14),
          // شبكة الحلقات
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 5,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
              childAspectRatio: 1,
            ),
            itemCount: currentSeason.episodesCount,
            itemBuilder: (_, i) => EpisodeCard(
              episodeNumber: i + 1,
              onTap: () => _showLoadingDialog(i + 1),
            ),
          ),
        ],
      ),
    );
  }

  void _showLoadingDialog(int ep) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => Dialog(
        backgroundColor: AppColors.background,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 70,
                height: 70,
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.15),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.movie_creation_outlined,
                    color: AppColors.primary, size: 36),
              ),
              const SizedBox(height: 20),
              const Text(
                'WatchNow',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'جاري تحميل الحلقة $ep...',
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 13,
                ),
              ),
              const SizedBox(height: 20),
              const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _DotIndicator(delay: 0),
                  SizedBox(width: 6),
                  _DotIndicator(delay: 200),
                  SizedBox(width: 6),
                  _DotIndicator(delay: 400),
                ],
              ),
            ],
          ),
        ),
      ),
    );

    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) Navigator.pop(context);
    });
  }

  // ====== قسم المشابه ======
  Widget _buildSimilarSection() {
    final similar = _repo.getSimilarSeries(series.similarIds);
    if (similar.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
          child: _sectionTitle('قد يعجبك أيضاً'),
        ),
        SizedBox(
          height: 200,
          child: ListView(
            padding: const EdgeInsets.only(right: 16, left: 6),
            scrollDirection: Axis.horizontal,
            children: similar
                .map((s) => ContentCard.fromSeries(
                      s,
                      onTap: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (_) => SeriesDetailsScreen(series: s),
                          ),
                        );
                      },
                    ))
                .toList(),
          ),
        ),
      ],
    );
  }

  Widget _sectionTitle(String title) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: AppColors.textPrimary,
            fontSize: 17,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(width: 8),
        Container(
          width: 4,
          height: 22,
          decoration: BoxDecoration(
            gradient: AppColors.primaryGradient,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
      ],
    );
  }
}

/// نقطة تحريك في مؤشر التحميل
class _DotIndicator extends StatefulWidget {
  final int delay;
  const _DotIndicator({required this.delay});

  @override
  State<_DotIndicator> createState() => _DotIndicatorState();
}

class _DotIndicatorState extends State<_DotIndicator>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _anim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _anim = Tween<double>(begin: 0.4, end: 1).animate(
      CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut),
    );
    Future.delayed(Duration(milliseconds: widget.delay), () {
      if (mounted) _ctrl.repeat(reverse: true);
    });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _anim,
      child: Container(
        width: 8,
        height: 8,
        decoration: const BoxDecoration(
          color: AppColors.primary,
          shape: BoxShape.circle,
        ),
      ),
    );
  }
}
