import 'package:flutter/material.dart';
import '../../core/theme/AppTheme.dart';

/// رأس القسم مع زر "المزيد"
class SectionHeader extends StatelessWidget {
  final String title;
  final VoidCallback? onMorePressed;

  const SectionHeader({
    super.key,
    required this.title,
    this.onMorePressed,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 12),
      child: Row(
        children: [
          // الخط الجانبي الملون
          Container(
            width: 4,
            height: 22,
            decoration: BoxDecoration(
              gradient: AppColors.primaryGradient,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 10),
          // عنوان القسم
          Text(
            title,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
          const Spacer(),
          // زر المزيد
          if (onMorePressed != null)
            GestureDetector(
              onTap: onMorePressed,
              child: const Text(
                'المزيد',
                style: TextStyle(
                  color: AppColors.primary,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// قسم أفقي قابل للتمرير
class HorizontalSection extends StatelessWidget {
  final String title;
  final List<Widget> items;
  final VoidCallback? onMorePressed;

  const HorizontalSection({
    super.key,
    required this.title,
    required this.items,
    this.onMorePressed,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(title: title, onMorePressed: onMorePressed),
        SizedBox(
          height: 210,
          child: ListView(
            padding: const EdgeInsets.only(right: 16, left: 6),
            scrollDirection: Axis.horizontal,
            children: items,
          ),
        ),
      ],
    );
  }
}
