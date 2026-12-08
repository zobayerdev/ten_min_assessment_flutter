import '../entities/notice.dart';

abstract interface class NoticeRepository {
  Future<List<Notice>> getNotices({bool unreadOnly = false});
  Future<void> markAsRead(String id);
  Future<void> markAsUnread(String id);
  Future<int> markAllAsRead();
  void armNextCallFailure();
  bool get isNextCallFailureArmed;
  Future<void> resetDemoData();
}
