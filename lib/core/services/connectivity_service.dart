import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';

/// Injectable connectivity abstraction so offline behavior can be verified in
/// both real device runs and unit/widget tests.
abstract class ConnectivityChecker {
  Stream<bool> get connectivityStream;
  Future<bool> checkConnectivity();
  void dispose();
}

/// Concrete [ConnectivityChecker] backed by `connectivity_plus`.
///
/// Reused from the starter project and adapted for Riverpod injection.
class ConnectivityService implements ConnectivityChecker {
  ConnectivityService({Connectivity? connectivity})
    : _connectivity = connectivity ?? Connectivity();

  final Connectivity _connectivity;
  StreamController<bool>? _connectivityController;
  StreamSubscription<List<ConnectivityResult>>? _subscription;

  @override
  Stream<bool> get connectivityStream {
    _connectivityController ??= StreamController<bool>.broadcast(
      onCancel: () {
        _subscription?.cancel();
        _subscription = null;
        _connectivityController?.close();
        _connectivityController = null;
      },
    );
    _startListening();
    return _connectivityController!.stream;
  }

  void _startListening() {
    if (_subscription != null) return;

    _subscription = _connectivity.onConnectivityChanged.listen(
      (List<ConnectivityResult> results) {
        _connectivityController?.add(_hasConnection(results));
      },
      onError: (_) {
        _connectivityController?.add(false);
      },
    );
  }

  @override
  Future<bool> checkConnectivity() async {
    try {
      final results = await _connectivity.checkConnectivity();
      return _hasConnection(results);
    } catch (_) {
      return false;
    }
  }

  bool _hasConnection(List<ConnectivityResult> results) {
    return results.any(
      (result) =>
          result == ConnectivityResult.mobile ||
          result == ConnectivityResult.wifi ||
          result == ConnectivityResult.ethernet ||
          result == ConnectivityResult.vpn,
    );
  }

  @override
  void dispose() {
    _subscription?.cancel();
    _connectivityController?.close();
    _subscription = null;
    _connectivityController = null;
  }
}
