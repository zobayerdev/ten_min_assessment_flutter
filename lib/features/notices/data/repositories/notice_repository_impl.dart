import '../../domain/entities/notice.dart';
import '../../domain/repositories/notice_repository.dart';
import '../datasources/mock_notice_api.dart';
import '../models/notice_dto.dart';

class NoticeRepositoryImpl implements NoticeRepository {
  NoticeRepositoryImpl(this._api);
  final MockNoticeApi _api;

  @override
  Future<List<Notice>> getNotices({bool unreadOnly = false}) async {
    final response = await _api.dio.get<Map<String, dynamic>>(
          '/notices',
          queryParameters: unreadOnly ? {'filter': 'unread'} : null,
        );
    final rawList = (response.data?['notices'] as List?) ?? [];
    return rawList
        .map((e) => NoticeDto.fromJson(e as Map<String, dynamic>).toDomain())
        .toList();
  }

  @override
  Future<void> markAsRead(String id) async {
    await _api.dio.post<Map<String, dynamic>>('/notices/$id/read');
  }

  @override
  Future<void> markAsUnread(String id) async {
    await _api.dio.post<Map<String, dynamic>>('/notices/$id/unread');
  }

  @override
  Future<int> markAllAsRead() async {
    final response = await _api.dio.post<Map<String, dynamic>>('/notices/read-all');
    return (response.data?['updated'] as int?) ?? 0;
  }

  @override
  void armNextCallFailure() {
    _api.failNextRequestOnce = true;
  }

  @override
  bool get isNextCallFailureArmed => _api.failNextRequestOnce;

  @override
  Future<void> resetDemoData() async {
    await _api.reset();
  }
}
