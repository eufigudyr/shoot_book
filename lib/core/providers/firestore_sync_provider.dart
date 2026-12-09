import 'dart:async';

import 'package:flutter/foundation.dart';

class FirestoreSyncProvider extends ChangeNotifier {
  FirestoreSyncProvider._();

  static final FirestoreSyncProvider instance = FirestoreSyncProvider._();

  int _pendingWrites = 0;
  String? _lastError;

  int get pendingWrites => _pendingWrites;
  String? get lastError => _lastError;

  void trackWrite(Future<void> write) {
    _pendingWrites++;
    _lastError = null;
    notifyListeners();

    unawaited(
      write.then<void>(
        (_) {
          _pendingWrites--;
          notifyListeners();
        },
        onError: (Object error, StackTrace stackTrace) {
          _pendingWrites--;
          _lastError = error.toString();
          debugPrint('Firestore write failed to sync: $error');
          notifyListeners();
        },
      ),
    );
  }

  void dismissError() {
    if (_lastError == null) return;
    _lastError = null;
    notifyListeners();
  }
}
