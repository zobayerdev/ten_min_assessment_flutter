import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/entities/notice.dart';
import '../../domain/repositories/notice_repository.dart';

part 'notices_provider.freezed.dart';
part 'notices_provider.g.dart';

enum ReadFilter { all, unread }

enum NoticeFeedbackType {
  singleSaveFailed,
  allSaveFailed,
  markedReadUndo,
  markedUnreadUndo,
}

@freezed
class NoticeFeedbackEvent with _$NoticeFeedbackEvent {
  const factory NoticeFeedbackEvent({
    required NoticeFeedbackType type,
    String? noticeId,
    required int timestamp,
  }) = _NoticeFeedbackEvent;
}

@freezed
class NoticesViewState with _$NoticesViewState {
  const NoticesViewState._();

  const factory NoticesViewState({
    @Default([]) List<Notice> notices,
    @Default(ReadFilter.all) ReadFilter readFilter,
    NoticeCategory? selectedCategory,
    @Default({}) Set<String> expandedIds,
    @Default({}) Set<String> inFlightIds,
    @Default(false) bool isMarkingAll,
    @Default(false) bool failNextArmed,
    NoticeFeedbackEvent? feedbackEvent,
  }) = _NoticesViewState;

  int get unreadCount => notices.where((n) => !n.isRead).length;

  List<Notice> get filteredNotices {
    return notices.where((n) {
      if (readFilter == ReadFilter.unread && n.isRead) return false;
      if (selectedCategory != null && n.category != selectedCategory) {
        return false;
      }
      return true;
    }).toList();
  }
}

/// Overridden in main.dart so presentation never imports data layer.
@Riverpod(keepAlive: true)
NoticeRepository noticeRepository(NoticeRepositoryRef ref) {
  throw UnimplementedError('Must be overridden in ProviderScope');
}

@riverpod
class NoticesController extends _$NoticesController {
  @override
  Future<NoticesViewState> build() async {
    final repo = ref.read(noticeRepositoryProvider);
    final items = await repo.getNotices();
    return NoticesViewState(
      notices: items,
      failNextArmed: repo.isNextCallFailureArmed,
    );
  }

  Future<void> refresh() async {
    final prev = state.valueOrNull;
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final repo = ref.read(noticeRepositoryProvider);
      final items = await repo.getNotices();
      return (prev ?? const NoticesViewState()).copyWith(
        notices: items,
        failNextArmed: repo.isNextCallFailureArmed,
      );
    });
  }

  void setReadFilter(ReadFilter filter) {
    final current = state.valueOrNull;
    if (current == null) return;
    state = AsyncData(current.copyWith(readFilter: filter));
  }

  void setCategoryFilter(NoticeCategory? category) {
    final current = state.valueOrNull;
    if (current == null) return;
    state = AsyncData(current.copyWith(selectedCategory: category));
  }

  void armNextFailure() {
    final repo = ref.read(noticeRepositoryProvider);
    repo.armNextCallFailure();
    final current = state.valueOrNull;
    if (current != null) {
      state = AsyncData(current.copyWith(failNextArmed: true));
    }
  }

  Future<void> resetDemoData() async {
    final repo = ref.read(noticeRepositoryProvider);
    await repo.resetDemoData();
    await refresh();
  }

  /// Tapping a card expands/collapses it in place AND marks it read optimistically.
  Future<void> onNoticeTap(String id) async {
    final current = state.valueOrNull;
    if (current == null) return;

    // Toggle in-place expansion immediately
    final updatedExpanded = Set<String>.from(current.expandedIds);
    if (updatedExpanded.contains(id)) {
      updatedExpanded.remove(id);
    } else {
      updatedExpanded.add(id);
    }

    final target = current.notices.firstWhere((n) => n.id == id);

    // If already read or currently saving, only update expansion state (double-tap safe)
    if (target.isRead || current.inFlightIds.contains(id)) {
      state = AsyncData(current.copyWith(expandedIds: updatedExpanded));
      return;
    }

    await _optimisticSetRead(
      id: id,
      targetRead: true,
      updatedExpanded: updatedExpanded,
      showUndoToast: false,
    );
  }

  /// Bonus swipe action with Undo support
  Future<void> toggleReadBySwipe(String id) async {
    final current = state.valueOrNull;
    if (current == null || current.inFlightIds.contains(id)) return;
    final target = current.notices.firstWhere((n) => n.id == id);
    await _optimisticSetRead(
      id: id,
      targetRead: !target.isRead,
      updatedExpanded: current.expandedIds,
      showUndoToast: true,
    );
  }

  Future<void> retryMarkAsRead(String id) async {
    final current = state.valueOrNull;
    if (current == null || current.inFlightIds.contains(id)) return;
    await _optimisticSetRead(
      id: id,
      targetRead: true,
      updatedExpanded: current.expandedIds,
      showUndoToast: false,
    );
  }

  Future<void> _optimisticSetRead({
    required String id,
    required bool targetRead,
    required Set<String> updatedExpanded,
    required bool showUndoToast,
  }) async {
    final current = state.valueOrNull;
    if (current == null) return;

    final previousNotices = current.notices;
    final optimisticNotices = previousNotices
        .map((n) => n.id == id ? n.copyWith(isRead: targetRead) : n)
        .toList();

    final lockedIds = Set<String>.from(current.inFlightIds)..add(id);

    state = AsyncData(
      current.copyWith(
        notices: optimisticNotices,
        expandedIds: updatedExpanded,
        inFlightIds: lockedIds,
        feedbackEvent: showUndoToast
            ? NoticeFeedbackEvent(
                type: targetRead
                    ? NoticeFeedbackType.markedReadUndo
                    : NoticeFeedbackType.markedUnreadUndo,
                noticeId: id,
                timestamp: DateTime.now().microsecondsSinceEpoch,
              )
            : current.feedbackEvent,
      ),
    );

    final repo = ref.read(noticeRepositoryProvider);
    try {
      if (targetRead) {
        await repo.markAsRead(id);
      } else {
        await repo.markAsUnread(id);
      }
      final latest = state.valueOrNull;
      if (latest != null) {
        final unlocked = Set<String>.from(latest.inFlightIds)..remove(id);
        state = AsyncData(
          latest.copyWith(
            inFlightIds: unlocked,
            failNextArmed: repo.isNextCallFailureArmed,
          ),
        );
      }
    } catch (_) {
      // Kindly roll back only the failed item to its previous read state
      final latest = state.valueOrNull;
      if (latest != null) {
        final rolledBackNotices = latest.notices
            .map((n) => n.id == id ? n.copyWith(isRead: !targetRead) : n)
            .toList();
        final unlocked = Set<String>.from(latest.inFlightIds)..remove(id);

        state = AsyncData(
          latest.copyWith(
            notices: rolledBackNotices,
            inFlightIds: unlocked,
            failNextArmed: repo.isNextCallFailureArmed,
            feedbackEvent: NoticeFeedbackEvent(
              type: NoticeFeedbackType.singleSaveFailed,
              noticeId: id,
              timestamp: DateTime.now().microsecondsSinceEpoch,
            ),
          ),
        );
      }
    }
  }

  Future<void> markAllAsRead() async {
    final current = state.valueOrNull;
    if (current == null || current.isMarkingAll || current.unreadCount == 0) {
      return;
    }

    final previousNotices = current.notices;
    final optimisticNotices =
        previousNotices.map((n) => n.copyWith(isRead: true)).toList();

    state = AsyncData(
      current.copyWith(
        notices: optimisticNotices,
        isMarkingAll: true,
      ),
    );

    final repo = ref.read(noticeRepositoryProvider);
    try {
      await repo.markAllAsRead();
      final latest = state.valueOrNull;
      if (latest != null) {
        state = AsyncData(
          latest.copyWith(
            isMarkingAll: false,
            failNextArmed: repo.isNextCallFailureArmed,
          ),
        );
      }
    } catch (_) {
      final latest = state.valueOrNull;
      if (latest != null) {
        state = AsyncData(
          latest.copyWith(
            notices: previousNotices,
            isMarkingAll: false,
            failNextArmed: repo.isNextCallFailureArmed,
            feedbackEvent: NoticeFeedbackEvent(
              type: NoticeFeedbackType.allSaveFailed,
              timestamp: DateTime.now().microsecondsSinceEpoch,
            ),
          ),
        );
      }
    }
  }
}
