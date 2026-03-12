import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../../core/theme/AppTheme.dart';
import '../../data/models/MovieModel.dart';
import '../../data/models/SeriesModel.dart';

/// بطاقة الفيلم أو المسلسل
class ContentCard extends StatelessWidget {
  final String id;
  final String title;
  final String poster;
  final double rating;
  final bool isHD;
  final bool isNew;
  final VoidCallback? onTap;
  final double width;
  final double height;

  const ContentCard({
    super.key,
    required this.id,
    required this.title,
    required this.poster,
    required this.rating,
    this.isHD = false,
    this.isNew = false,
    this.onTap,
    this.width = 120,
    this.height = 175,
  });

  factory ContentCard.fromMovie(MovieModel movie,
      {VoidCallback? onTap, double width = 120, double height = 175}) {
    return ContentCard(
      id: movie.id,
      title: movie.title,
      poster: movie.poster,
      rating: movie.rating,
      isHD: movie.isHD,
      isNew: movie.isNew,
      onTap: onTap,
      width: width,
      height: height,
    );
  }

  factory ContentCard.fromSeries(SeriesModel series,
      {VoidCallback? onTap, double width = 120, double height = 175}) {
    return ContentCard(
      id: series.id,
      title: series.title,
      poster: series.poster,
      rating: series.rating,
      isHD: series.isHD,
      isNew: series.isNew,
      onTap: onTap,
      width: width,
      height: height,
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        margin: const EdgeInsets.only(left: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // الصورة مع الشارات
            Stack(
              children: [
                // الصورة الرئيسية
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: CachedNetworkImage(
                    imageUrl: poster,
                    width: width,
                    height: height,
                    fit: BoxFit.cover,
                    placeholder: (_, __) => Container(
                      width: width,
                      height: height,
                      decoration: BoxDecoration(
                        color: AppColors.card,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Center(
                        child: CircularProgressIndicator(
                          color: AppColors.primary,
                          strokeWidth: 2,
                        ),
                      ),
                    ),
                    errorWidget: (_, __, ___) => Container(
                      width: width,
                      height: height,
                      decoration: BoxDecoration(
                        color: AppColors.card,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(Icons.movie, color: AppColors.textHint),
                    ),
                  ),
                ),
                // تدرج في الأسفل
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Container(
                    height: height * 0.4,
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.only(
                        bottomLeft: Radius.circular(10),
                        bottomRight: Radius.circular(10),
                      ),
                      gradient: AppColors.cardGradient,
                    ),
                  ),
                ),
                // شارة HD أو جديد
                Positioned(
                  top: 6,
                  right: 6,
                  child: _buildBadge(),
                ),
                // التقييم في الأسفل
                Positioned(
                  bottom: 6,
                  right: 6,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.star_rounded,
                          color: AppColors.gold, size: 12),
                      const SizedBox(width: 2),
                      Text(
                        rating.toStringAsFixed(1),
                        style: const TextStyle(
                          color: AppColors.gold,
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            // اسم العمل
            Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBadge() {
    if (isNew) {
      return _badge('جديد', AppColors.success);
    } else if (isHD) {
      return _badge('HD', AppColors.primary);
    }
    return const SizedBox.shrink();
  }

  Widget _badge(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 9,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
