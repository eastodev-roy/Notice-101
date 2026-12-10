import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/entities/notice_entity.dart';

part 'notice_filter_provider.g.dart';

/// Holds the currently selected notice board filter chip.
@riverpod
class ActiveNoticeFilter extends _$ActiveNoticeFilter {
  @override
  NoticeFilter build() => NoticeFilter.all;

  void select(NoticeFilter filter) {
    if (state != filter) {
      state = filter;
    }
  }
}
