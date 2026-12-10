import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import '../../../../core/localization/locale_keys.dart';
import '../../../../core/widgets/shimmer_widgets.dart';

/// Skeleton loading view matching the notice card layout during the 5-second fetch.
class NoticeLoading extends StatelessWidget {
  const NoticeLoading({super.key, this.itemCount = 5});

  final int itemCount;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: LocaleKeys.a11yLoadingNotices.tr(),
      liveRegion: true,
      child: SingleChildScrollView(
        physics: const NeverScrollableScrollPhysics(),
        child: ShimmerWidgets.buildNoticeListSkeleton(
          context,
          itemCount: itemCount,
        ),
      ),
    );
  }
}
