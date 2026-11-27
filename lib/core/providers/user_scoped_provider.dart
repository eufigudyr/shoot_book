import 'package:flutter/foundation.dart';

abstract class UserScopedProvider extends ChangeNotifier {
  String? _userId;
  int _loadVersion = 0;

  String? get userId => _userId;

  int beginLoad() => ++_loadVersion;

  bool isCurrentLoad(int version, String? loadUserId) =>
      version == _loadVersion && loadUserId == _userId;

  Future<void> setUserId(String? userId) async {
    if (_userId == userId) return;

    _userId = userId;
    _loadVersion++;
    await onUserChanged();
  }

  @protected
  Future<void> onUserChanged();
}
