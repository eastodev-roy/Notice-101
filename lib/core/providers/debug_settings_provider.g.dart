// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'debug_settings_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Deterministic debug-only failure switches for verifying error, empty,
/// and rollback states without random errors.

@ProviderFor(DebugSettingsController)
final debugSettingsControllerProvider = DebugSettingsControllerProvider._();

/// Deterministic debug-only failure switches for verifying error, empty,
/// and rollback states without random errors.
final class DebugSettingsControllerProvider
    extends $NotifierProvider<DebugSettingsController, DebugSettingsState> {
  /// Deterministic debug-only failure switches for verifying error, empty,
  /// and rollback states without random errors.
  DebugSettingsControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'debugSettingsControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$debugSettingsControllerHash();

  @$internal
  @override
  DebugSettingsController create() => DebugSettingsController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DebugSettingsState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DebugSettingsState>(value),
    );
  }
}

String _$debugSettingsControllerHash() =>
    r'46bb3a679a5e0f271dc03de068412c56fb000483';

/// Deterministic debug-only failure switches for verifying error, empty,
/// and rollback states without random errors.

abstract class _$DebugSettingsController extends $Notifier<DebugSettingsState> {
  DebugSettingsState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<DebugSettingsState, DebugSettingsState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<DebugSettingsState, DebugSettingsState>,
              DebugSettingsState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
