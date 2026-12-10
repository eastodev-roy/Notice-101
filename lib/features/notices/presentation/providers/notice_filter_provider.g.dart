// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notice_filter_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Holds the currently selected notice board filter chip.

@ProviderFor(ActiveNoticeFilter)
final activeNoticeFilterProvider = ActiveNoticeFilterProvider._();

/// Holds the currently selected notice board filter chip.
final class ActiveNoticeFilterProvider
    extends $NotifierProvider<ActiveNoticeFilter, NoticeFilter> {
  /// Holds the currently selected notice board filter chip.
  ActiveNoticeFilterProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'activeNoticeFilterProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$activeNoticeFilterHash();

  @$internal
  @override
  ActiveNoticeFilter create() => ActiveNoticeFilter();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoticeFilter value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NoticeFilter>(value),
    );
  }
}

String _$activeNoticeFilterHash() =>
    r'5bb4e4542055e898a1e86149dcbe7d2df0e6ac26';

/// Holds the currently selected notice board filter chip.

abstract class _$ActiveNoticeFilter extends $Notifier<NoticeFilter> {
  NoticeFilter build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<NoticeFilter, NoticeFilter>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<NoticeFilter, NoticeFilter>,
              NoticeFilter,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
