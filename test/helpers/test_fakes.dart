import 'dart:async';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:notice_101/core/services/connectivity_service.dart';
import 'package:notice_101/core/services/storage_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FakeConnectivityChecker implements ConnectivityChecker {
  FakeConnectivityChecker({this.isOnline = true});

  bool isOnline;
  final StreamController<bool> _controller = StreamController<bool>.broadcast();

  void setOnline(bool value) {
    isOnline = value;
    _controller.add(value);
  }

  @override
  Future<bool> checkConnectivity() async => isOnline;

  @override
  Stream<bool> get connectivityStream => _controller.stream;

  @override
  void dispose() {
    _controller.close();
  }
}

class FileAssetBundle extends CachingAssetBundle {
  @override
  Future<ByteData> load(String key) {
    final bytes = File(key).readAsBytesSync();
    return SynchronousFuture(ByteData.sublistView(bytes));
  }

  @override
  Future<String> loadString(String key, {bool cache = true}) {
    return SynchronousFuture(File(key).readAsStringSync());
  }
}

Future<StorageService> createTestStorage([
  Map<String, Object> initialValues = const {},
]) async {
  SharedPreferences.setMockInitialValues(initialValues);
  final service = StorageService();
  await service.init();
  return service;
}
