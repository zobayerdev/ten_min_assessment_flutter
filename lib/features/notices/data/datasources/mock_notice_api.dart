// ignore_for_file: unnecessary_import

import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'package:dio/dio.dart';
import 'package:flutter/services.dart';
import '../../../../core/storage/local_storage_service.dart';

class MockNoticeApi {
  MockNoticeApi(this._storage) {
    dio = Dio(BaseOptions(baseUrl: 'https://mock.notice101.local'))
      ..httpClientAdapter = _MockDioAdapter(this);
  }

  final LocalStorageService _storage;
  late final Dio dio;

  List? _memoryStore;
  bool failNextRequestOnce = false;

  // ১. Loading State-এর জন্য ৫ সেকেন্ড ডিলে
  Duration simulatedLatency = const Duration(seconds: 5);

  Future<void> _ensureInitialized() async {
    if (_memoryStore != null) return;
    final raw = await rootBundle.loadString('assets/mock/notices.json');
    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    final list = (decoded['notices'] as List).cast();

    final savedRead = _storage.getSavedReadIds();
    final savedUnread = _storage.getSavedUnreadOverrideIds();

    _memoryStore = list.map((item) {
      final copy = Map<String, dynamic>.from(item);
      final id = copy['id'] as String;
      if (savedRead.contains(id)) {
        copy['is_read'] = true;
      } else if (savedUnread.contains(id)) {
        copy['is_read'] = false;
      }
      return copy;
    }).toList();
  }

  Future<void> reset() async {
    await _storage.clearAll();
    _memoryStore = null;
    await _ensureInitialized();
  }
}

class _MockDioAdapter implements HttpClientAdapter {
  _MockDioAdapter(this._api);
  final MockNoticeApi _api;

  // ৩. Error State-এর জন্য আসল ইন্টারনেট কানেকশন চেক
  Future<bool> _hasInternet() async {
    try {
      final result = await InternetAddress.lookup('example.com');
      return result.isNotEmpty && result.first.rawAddress.isNotEmpty;
    } on SocketException {
      return false;
    }
  }

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    await Future<void>.delayed(_api.simulatedLatency);

    // ইন্টারনেট বন্ধ থাকলে বা ডিবাগ সুইচ অন থাকলে 503 এরর রিটার্ন করবে
    final online = await _hasInternet();
    if (!online || _api.failNextRequestOnce) {
      _api.failNextRequestOnce = false;
      return _jsonResponse(
        503,
        {'error': 'No internet connection'},
      );
    }

    await _api._ensureInitialized();

    final path = options.uri.path;
    final method = options.method.toUpperCase();

    // GET /notices or GET /notices?filter=unread
    if (method == 'GET' && path == '/notices') {
      final filter = options.uri.queryParameters['filter'];
      final items = _api._memoryStore!.where((n) {
        if (filter == 'unread') return n['is_read'] == false;
        return true;
      }).toList();

      return _jsonResponse(200, {
        'server_time': DateTime.now().toIso8601String(),
        // ২. Empty State দেখাতে চাইলে নিচের `items` কমেন্ট করে `[]` দিন:
        'notices': items,
        // 'notices': [],
      });
    }

    // POST /notices/read-all
    if (method == 'POST' && path == '/notices/read-all') {
      int updated = 0;
      final ids = <String>[];
      for (final item in _api._memoryStore!) {
        ids.add(item['id'] as String);
        if (item['is_read'] == false) {
          item['is_read'] = true;
          updated++;
        }
      }
      await _api._storage.setAllRead(ids);
      return _jsonResponse(200, {'updated': updated});
    }

    // POST /notices/{id}/read
    final readMatch = RegExp(r'^/notices/([^/]+)/read$').firstMatch(path);
    if (method == 'POST' && readMatch != null) {
      final id = readMatch.group(1)!;
      final target = _api._memoryStore!.firstWhere(
        (e) => e['id'] == id,
        orElse: () => <String, dynamic>{},
      );
      if (target.isEmpty) {
        return _jsonResponse(404, {'error': 'Notice not found'});
      }
      target['is_read'] = true;
      await _api._storage.setNoticeRead(id, isRead: true);
      return _jsonResponse(200, {'id': id, 'is_read': true});
    }

    // POST /notices/{id}/unread
    final unreadMatch = RegExp(r'^/notices/([^/]+)/unread$').firstMatch(path);
    if (method == 'POST' && unreadMatch != null) {
      final id = unreadMatch.group(1)!;
      final target = _api._memoryStore!.firstWhere(
        (e) => e['id'] == id,
        orElse: () => <String, dynamic>{},
      );
      if (target.isEmpty) {
        return _jsonResponse(404, {'error': 'Notice not found'});
      }
      target['is_read'] = false;
      await _api._storage.setNoticeRead(id, isRead: false);
      return _jsonResponse(200, {'id': id, 'is_read': false});
    }

    return _jsonResponse(404, {'error': 'Not found'});
  }

  ResponseBody _jsonResponse(int statusCode, Map<String, dynamic> body) {
    return ResponseBody.fromString(
      jsonEncode(body),
      statusCode,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}
