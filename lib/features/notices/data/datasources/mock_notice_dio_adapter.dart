import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:notice_101/core/storage/local_storage_service.dart';
import 'package:notice_101/features/notices/domain/entities/debug_fault_config.dart';

typedef MockJsonLoader = Future<String> Function();

/// Dio [HttpClientAdapter] serving mock notices from `assets/mock/notices.json`,
/// retaining read flags in memory and persisting overrides in [LocalStorageService].
class MockNoticeDioAdapter implements HttpClientAdapter {
  MockNoticeDioAdapter({
    required LocalStorageService storage,
    MockJsonLoader? jsonLoader,
    Duration loadDelay = const Duration(seconds: 5),
    Duration saveDelay = const Duration(milliseconds: 450),
  }) : this._internal(
         storage,
         jsonLoader ?? (() => rootBundle.loadString(_mockAssetPath)),
         loadDelay,
         saveDelay,
       );

  MockNoticeDioAdapter._internal(
    this._storage,
    this._jsonLoader,
    this.loadDelay,
    this.saveDelay,
  );

  static const _mockAssetPath = 'assets/mock/notices.json';

  final LocalStorageService _storage;
  final MockJsonLoader _jsonLoader;
  final Duration loadDelay;
  final Duration saveDelay;

  List<Map<String, dynamic>>? _inMemoryNotices;
  DebugFaultConfig _debugConfig = const DebugFaultConfig();

  DebugFaultConfig get debugConfig => _debugConfig;

  void setFailNextLoad(bool value) {
    _debugConfig = _debugConfig.copyWith(failNextLoad: value);
  }

  void setFailNextSave(bool value) {
    _debugConfig = _debugConfig.copyWith(failNextSave: value);
  }

  void setEmptyNextLoad(bool value) {
    _debugConfig = _debugConfig.copyWith(emptyNextLoad: value);
  }

  /// Clears stored read overrides and reloads defaults on the next request.
  Future<void> resetReadState() async {
    await _storage.clearReadFlags();
    _inMemoryNotices = null;
  }

  Future<List<Map<String, dynamic>>> _ensureLoaded() async {
    if (_inMemoryNotices != null) {
      return _inMemoryNotices!;
    }

    final raw = await _jsonLoader();
    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    final list = (decoded['notices'] as List<dynamic>)
        .cast<Map<String, dynamic>>()
        .map((item) => Map<String, dynamic>.from(item))
        .toList();

    final savedFlags = _storage.loadReadFlags();
    for (final notice in list) {
      final id = notice['id'] as String;
      if (savedFlags.containsKey(id)) {
        notice['is_read'] = savedFlags[id];
      }
    }

    _inMemoryNotices = list;
    return _inMemoryNotices!;
  }

  Future<void> _persistFlags() async {
    final notices = _inMemoryNotices;
    if (notices == null) return;
    final flags = <String, bool>{
      for (final item in notices) item['id'] as String: item['is_read'] == true,
    };
    await _storage.saveReadFlags(flags);
  }

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final method = options.method.toUpperCase();
    final path = options.path;

    if (method == 'GET' && path == '/notices') {
      await Future<void>.delayed(loadDelay);

      if (_debugConfig.failNextLoad) {
        _debugConfig = _debugConfig.copyWith(failNextLoad: false);
        return _jsonResponse({
          'error': 'Simulated network failure',
        }, statusCode: 503);
      }

      if (_debugConfig.emptyNextLoad) {
        _debugConfig = _debugConfig.copyWith(emptyNextLoad: false);
        return _jsonResponse({
          'server_time': DateTime.now().toUtc().toIso8601String(),
          'notices': <Map<String, dynamic>>[],
        });
      }

      final notices = await _ensureLoaded();
      final unreadOnly = options.queryParameters['filter'] == 'unread';
      final result = unreadOnly
          ? notices.where((n) => n['is_read'] != true).toList()
          : notices;

      return _jsonResponse({
        'server_time': DateTime.now().toUtc().toIso8601String(),
        'notices': result.map((n) => Map<String, dynamic>.from(n)).toList(),
      });
    }

    if (method == 'POST' && path == '/notices/read-all') {
      await Future<void>.delayed(saveDelay);

      if (_debugConfig.failNextSave) {
        _debugConfig = _debugConfig.copyWith(failNextSave: false);
        return _jsonResponse({
          'error': 'Simulated save failure',
        }, statusCode: 500);
      }

      final notices = await _ensureLoaded();
      var updated = 0;
      for (final notice in notices) {
        if (notice['is_read'] != true) {
          notice['is_read'] = true;
          updated++;
        }
      }
      await _persistFlags();

      return _jsonResponse({'updated': updated});
    }

    final singleNoticeMatch = RegExp(r'^/notices/([^/]+)/(read|unread)$')
        .firstMatch(path);
    if (method == 'POST' && singleNoticeMatch != null) {
      await Future<void>.delayed(saveDelay);

      if (_debugConfig.failNextSave) {
        _debugConfig = _debugConfig.copyWith(failNextSave: false);
        return _jsonResponse({
          'error': 'Simulated save failure',
        }, statusCode: 500);
      }

      final id = singleNoticeMatch.group(1)!;
      final markRead = singleNoticeMatch.group(2) == 'read';
      final notices = await _ensureLoaded();

      final index = notices.indexWhere((n) => n['id'] == id);
      if (index == -1) {
        return _jsonResponse({'error': 'Notice not found'}, statusCode: 404);
      }

      notices[index]['is_read'] = markRead;
      await _persistFlags();

      return _jsonResponse({'id': id, 'is_read': markRead});
    }

    return _jsonResponse({'error': 'Not found'}, statusCode: 404);
  }

  ResponseBody _jsonResponse(
    Map<String, dynamic> body, {
    int statusCode = 200,
  }) {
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
