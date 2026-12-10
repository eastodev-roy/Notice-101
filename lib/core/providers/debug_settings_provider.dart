import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'debug_settings_provider.freezed.dart';
part 'debug_settings_provider.g.dart';

@freezed
abstract class DebugSettingsState with _$DebugSettingsState {
  const factory DebugSettingsState({
    @Default(false) bool failNextLoadOnce,
    @Default(false) bool failNextSaveOnce,
    @Default(false) bool simulateEmptyResponse,
  }) = _DebugSettingsState;
}

/// Deterministic debug-only failure switches for verifying error, empty,
/// and rollback states without random errors.
@Riverpod(keepAlive: true)
class DebugSettingsController extends _$DebugSettingsController {
  @override
  DebugSettingsState build() => const DebugSettingsState();

  void setFailNextLoadOnce(bool value) {
    state = state.copyWith(failNextLoadOnce: value);
  }

  void setFailNextSaveOnce(bool value) {
    state = state.copyWith(failNextSaveOnce: value);
  }

  void setSimulateEmptyResponse(bool value) {
    state = state.copyWith(simulateEmptyResponse: value);
  }

  /// Atomically consumes [failNextLoadOnce] if active.
  bool consumeFailNextLoad() {
    if (!state.failNextLoadOnce) return false;
    state = state.copyWith(failNextLoadOnce: false);
    return true;
  }

  /// Atomically consumes [failNextSaveOnce] if active.
  bool consumeFailNextSave() {
    if (!state.failNextSaveOnce) return false;
    state = state.copyWith(failNextSaveOnce: false);
    return true;
  }

  void resetAll() {
    state = const DebugSettingsState();
  }
}
