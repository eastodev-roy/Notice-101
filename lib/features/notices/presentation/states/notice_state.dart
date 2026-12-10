import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/notice_entity.dart';

part 'notice_state.freezed.dart';

/// One-shot UI feedback events emitted by [NoticeController] and consumed by
/// [NoticeScreen] via `ref.listen`.
@freezed
sealed class NoticeUiEvent with _$NoticeUiEvent {
  const factory NoticeUiEvent.saveSingleFailed({
    required int sequenceId,
    required String noticeId,
    required bool targetReadState,
  }) = NoticeSaveSingleFailedEvent;

  const factory NoticeUiEvent.saveAllFailed({required int sequenceId}) =
      NoticeSaveAllFailedEvent;

  const factory NoticeUiEvent.refreshFailed({required int sequenceId}) =
      NoticeRefreshFailedEvent;

  const factory NoticeUiEvent.swipeReadToggled({
    required int sequenceId,
    required String noticeId,
    required bool newReadState,
  }) = NoticeSwipeToggledEvent;

  const factory NoticeUiEvent.resetCompleted({required int sequenceId}) =
      NoticeResetCompletedEvent;
}

/// Canonical immutable presentation state for the Notice 101 notice board.
@freezed
abstract class NoticeState with _$NoticeState {
  const factory NoticeState({
    required List<NoticeEntity> notices,
    @Default(<String>{}) Set<String> expandedIds,
    @Default(<String>{}) Set<String> retainedUnreadIds,
    @Default(<String>{}) Set<String> inFlightNoticeIds,
    @Default(false) bool isBulkMarkingRead,
    @Default(false) bool isRefreshing,
    NoticeUiEvent? pendingEvent,
  }) = _NoticeState;
}
