import 'dart:async';

import 'package:flutter/foundation.dart';

import '../models/shoot_model.dart';
import '../services/firestore_service.dart';
import 'user_scoped_provider.dart';

class ShootProvider extends UserScopedProvider {
  final FirestoreService _firestore = FirestoreService();
  StreamSubscription<List<ShootModel>>? _subscription;

  List<ShootModel> _shoots = [];
  bool _isLoading = false;

  List<ShootModel> get shoots => _shoots;
  bool get isLoading => _isLoading;

  @override
  Future<void> onUserChanged() async {
    _shoots = [];
    _isLoading = false;
    notifyListeners();
    await loadShoots();
  }

  Future<void> loadShoots() async {
    final loadUserId = userId;
    final loadVersion = beginLoad();
    final previousSubscription = _subscription;
    _subscription = null;
    await previousSubscription?.cancel();
    if (!isCurrentLoad(loadVersion, loadUserId)) return;

    if (loadUserId == null) {
      _shoots = [];
      _isLoading = false;
      notifyListeners();
      return;
    }

    _isLoading = true;
    notifyListeners();
    _subscription = _firestore
        .getShootsStream(loadUserId)
        .listen(
          (shoots) {
            if (!isCurrentLoad(loadVersion, loadUserId)) return;
            _shoots = shoots;
            _isLoading = false;
            notifyListeners();
          },
          onError: (Object error) {
            if (!isCurrentLoad(loadVersion, loadUserId)) return;
            debugPrint('Помилка завантаження зйомок: $error');
            _isLoading = false;
            notifyListeners();
          },
        );
  }

  Future<void> addShoot(ShootModel shoot) async {
    await _firestore.addShoot(_requireUserId(), shoot);
  }

  Future<void> deleteShoot(int index) async {
    if (index < 0 || index >= _shoots.length) return;
    await _firestore.deleteShoot(_requireUserId(), _shoots[index].id);
  }

  Future<void> updateShoot(int index, ShootModel updatedShoot) async {
    if (index < 0 || index >= _shoots.length) return;
    await _firestore.updateShoot(
      _requireUserId(),
      _shoots[index].id,
      updatedShoot,
    );
  }

  @override
  void dispose() {
    unawaited(_subscription?.cancel());
    super.dispose();
  }

  String _requireUserId() {
    final currentUserId = userId;
    if (currentUserId == null) {
      throw StateError('A signed-in user is required to modify shoots.');
    }
    return currentUserId;
  }
}
