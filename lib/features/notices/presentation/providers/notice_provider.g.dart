// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notice_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Manages the canonical notice collection, optimistic updates, rollback,
/// retry, pull-to-refresh, and deterministic concurrency protection.

@ProviderFor(NoticeController)
final noticeControllerProvider = NoticeControllerProvider._();

/// Manages the canonical notice collection, optimistic updates, rollback,
/// retry, pull-to-refresh, and deterministic concurrency protection.
final class NoticeControllerProvider
    extends $AsyncNotifierProvider<NoticeController, NoticeState> {
  /// Manages the canonical notice collection, optimistic updates, rollback,
  /// retry, pull-to-refresh, and deterministic concurrency protection.
  NoticeControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: _noRetry,
        name: r'noticeControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticeControllerHash();

  @$internal
  @override
  NoticeController create() => NoticeController();
}

String _$noticeControllerHash() => r'ee2d1180a3dd4fa48fe30b09f3edbe6d86563c5b';

/// Manages the canonical notice collection, optimistic updates, rollback,
/// retry, pull-to-refresh, and deterministic concurrency protection.

abstract class _$NoticeController extends $AsyncNotifier<NoticeState> {
  FutureOr<NoticeState> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<NoticeState>, NoticeState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<NoticeState>, NoticeState>,
              AsyncValue<NoticeState>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Derived unread count computed from the canonical notice collection.

@ProviderFor(unreadNoticeCount)
final unreadNoticeCountProvider = UnreadNoticeCountProvider._();

/// Derived unread count computed from the canonical notice collection.

final class UnreadNoticeCountProvider extends $FunctionalProvider<int, int, int>
    with $Provider<int> {
  /// Derived unread count computed from the canonical notice collection.
  UnreadNoticeCountProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'unreadNoticeCountProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$unreadNoticeCountHash();

  @$internal
  @override
  $ProviderElement<int> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  int create(Ref ref) {
    return unreadNoticeCount(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$unreadNoticeCountHash() => r'a8cc589bd569479b5efa6aefca85010cb757d493';

/// Derived notice list filtered by the active filter chip.

@ProviderFor(filteredNotices)
final filteredNoticesProvider = FilteredNoticesProvider._();

/// Derived notice list filtered by the active filter chip.

final class FilteredNoticesProvider
    extends
        $FunctionalProvider<
          List<NoticeEntity>,
          List<NoticeEntity>,
          List<NoticeEntity>
        >
    with $Provider<List<NoticeEntity>> {
  /// Derived notice list filtered by the active filter chip.
  FilteredNoticesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'filteredNoticesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$filteredNoticesHash();

  @$internal
  @override
  $ProviderElement<List<NoticeEntity>> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  List<NoticeEntity> create(Ref ref) {
    return filteredNotices(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<NoticeEntity> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<NoticeEntity>>(value),
    );
  }
}

String _$filteredNoticesHash() => r'dd046fd341b33eac15aa9c9f0333d4a56bdcdd82';
