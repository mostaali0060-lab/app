import 'package:flutter/material.dart';
import '../../core/theme/AppTheme.dart';
import '../../data/models/SeriesModel.dart';

/// بطاقة الحلقة في شبكة المواسم
class EpisodeCard extends StatelessWidget {
  final int episodeNumber;
  final bool isWatched;
  final VoidCallback? onTap;

  const EpisodeCard({
    super.key,
    required this.episodeNumber,
    this.isWatched = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          color: isWatched ? AppColors.primary.withOpacity(0.2) : AppColors.card,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: isWatched ? AppColors.primary : AppColors.cardLight,
            width: 1,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'الحلقة',
              style: TextStyle(
                color: isWatched
                    ? AppColors.primary
                    : AppColors.textHint,
                fontSize: 9,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              '$episodeNumber',
              style: TextStyle(
                color: isWatched
                    ? AppColors.primary
                    : AppColors.textPrimary,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// بطاقة الموسم للـ Dropdown المخصص
class SeasonDropdown extends StatelessWidget {
  final List<SeasonModel> seasons;
  final int selectedIndex;
  final ValueChanged<int> onChanged;

  const SeasonDropdown({
    super.key,
    required this.seasons,
    required this.selectedIndex,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _showSeasonPicker(context),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.primary, width: 1.5),
        ),
        child: Row(
          children: [
            // سهم أسفل
            const Icon(Icons.keyboard_arrow_down_rounded,
                color: AppColors.primary, size: 22),
            const Spacer(),
            // اسم الموسم
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  'الموسم ${seasons[selectedIndex].seasonNumber}',
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  '${seasons[selectedIndex].episodesCount} حلقة',
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showSeasonPicker(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => _SeasonPickerSheet(
        seasons: seasons,
        selectedIndex: selectedIndex,
        onChanged: (i) {
          Navigator.pop(context);
          onChanged(i);
        },
      ),
    );
  }
}

class _SeasonPickerSheet extends StatelessWidget {
  final List<SeasonModel> seasons;
  final int selectedIndex;
  final ValueChanged<int> onChanged;

  const _SeasonPickerSheet({
    required this.seasons,
    required this.selectedIndex,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // مقبض
        Container(
          margin: const EdgeInsets.symmetric(vertical: 12),
          width: 40,
          height: 4,
          decoration: BoxDecoration(
            color: AppColors.textHint,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        // العنوان
        const Padding(
          padding: EdgeInsets.fromLTRB(16, 0, 16, 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(Icons.close, color: AppColors.textSecondary),
              Text(
                'اختر الموسم',
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
        const Divider(height: 1),
        // قائمة المواسم
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: seasons.length,
          itemBuilder: (_, i) {
            final isSelected = i == selectedIndex;
            return ListTile(
              onTap: () => onChanged(i),
              trailing: Text(
                'الموسم ${seasons[i].seasonNumber}',
                style: TextStyle(
                  color: isSelected
                      ? AppColors.primary
                      : AppColors.textPrimary,
                  fontSize: 15,
                  fontWeight: isSelected
                      ? FontWeight.bold
                      : FontWeight.normal,
                ),
              ),
              subtitle: Align(
                alignment: Alignment.centerRight,
                child: Text(
                  '${seasons[i].episodesCount} حلقة',
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 12,
                  ),
                ),
              ),
              leading: isSelected
                  ? const Icon(Icons.check_circle_rounded,
                      color: AppColors.primary)
                  : null,
            );
          },
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}
