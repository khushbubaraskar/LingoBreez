import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimens.dart';

/// Skeleton placeholders shown while the saved-words stream is loading.
/// A shimmering shape that mirrors the real card's layout feels far more
/// premium than a single centered spinner.
class VocabularyLoadingList extends StatelessWidget {
  const VocabularyLoadingList({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: AppColors.divider,
      highlightColor: AppColors.surface,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(
          horizontal: AppDimens.space20,
          vertical: AppDimens.space12,
        ),
        itemCount: 5,
        separatorBuilder: (_, __) => const SizedBox(height: AppDimens.space12),
        itemBuilder: (context, index) => _SkeletonCard(),
      ),
    );
  }
}

class _SkeletonCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 84,
      padding: const EdgeInsets.all(AppDimens.space16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppDimens.radiusLarge),
      ),
      child: Row(
        children: [
          const CircleAvatar(radius: 22, backgroundColor: Colors.white),
          const SizedBox(width: AppDimens.space16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(width: 120, height: 14, color: Colors.white),
                const SizedBox(height: AppDimens.space8),
                Container(width: 200, height: 12, color: Colors.white),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
