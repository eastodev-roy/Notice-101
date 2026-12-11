import 'package:material_ui/material_ui.dart';
import 'package:shimmer/shimmer.dart';
import '../theme/app_spacing.dart';
import '../theme/app_theme.dart';

/// Reusable shimmer skeleton widgets refactored from the starter project
/// for the Notice 101 notice board layout.
class ShimmerWidgets {
  ShimmerWidgets._();

  static Widget buildNoticeCardSkeleton(BuildContext context) {
    final noticeColors = context.noticeColors;

    return Shimmer.fromColors(
      baseColor: noticeColors.shimmerBase,
      highlightColor: noticeColors.shimmerHighlight,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: AppSpacing.cardIconSize,
            height: AppSpacing.cardIconSize,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: AppSpacing.xxs),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _line(widthFactor: 0.86, height: 10),
                  const SizedBox(height: AppSpacing.xxs),
                  _line(widthFactor: 0.64, height: 7),
                  const SizedBox(height: AppSpacing.xxs),
                  _line(widthFactor: 0.38, height: 7),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  static Widget _line({required double widthFactor, required double height}) {
    return FractionallySizedBox(
      widthFactor: widthFactor,
      child: Container(
        height: height,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
        ),
      ),
    );
  }

  static Widget buildNoticeListSkeleton(
    BuildContext context, {
    int itemCount = 5,
  }) {
    return ListView.separated(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.xs,
      ),
      itemCount: itemCount,
      separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm),
      itemBuilder: (context, _) => buildNoticeCardSkeleton(context),
    );
  }
}
