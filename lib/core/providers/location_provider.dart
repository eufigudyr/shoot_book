import 'dart:async';

import 'package:flutter/foundation.dart';

import '../models/location_model.dart';
import '../services/firestore_service.dart';
import 'user_scoped_provider.dart';

class LocationProvider extends UserScopedProvider {
  final FirestoreService _firestore = FirestoreService();
  StreamSubscription<List<LocationModel>>? _subscription;

  List<LocationModel> _locations = [];
  bool _isLoading = false;

  List<LocationModel> get locations => _locations;
  bool get isLoading => _isLoading;

  @override
  Future<void> onUserChanged() async {
    _locations = [];
    _isLoading = false;
    notifyListeners();
    await loadLocations();
  }

  Future<void> loadLocations() async {
    final loadUserId = userId;
    final loadVersion = beginLoad();
    final previousSubscription = _subscription;
    _subscription = null;
    await previousSubscription?.cancel();
    if (!isCurrentLoad(loadVersion, loadUserId)) return;

    if (loadUserId == null) {
      _locations = [];
      _isLoading = false;
      notifyListeners();
      return;
    }

    _isLoading = true;
    notifyListeners();
    _subscription = _firestore
        .getLocationsStream(loadUserId)
        .listen(
          (locations) {
            if (!isCurrentLoad(loadVersion, loadUserId)) return;
            _locations = locations;
            _isLoading = false;
            notifyListeners();
          },
          onError: (Object error) {
            if (!isCurrentLoad(loadVersion, loadUserId)) return;
            debugPrint('Помилка завантаження локацій: $error');
            _isLoading = false;
            notifyListeners();
          },
        );
  }

  Future<void> addLocation(LocationModel location) async {
    await _firestore.addLocation(_requireUserId(), location);
  }

  Future<void> deleteLocation(int index) async {
    if (index < 0 || index >= _locations.length) return;
    await _firestore.deleteLocation(_requireUserId(), _locations[index].id);
  }

  Future<void> updateLocation(int index, LocationModel updatedLocation) async {
    if (index < 0 || index >= _locations.length) return;
    await _firestore.updateLocation(
      _requireUserId(),
      _locations[index].id,
      updatedLocation,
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
      throw StateError('A signed-in user is required to modify locations.');
    }
    return currentUserId;
  }
}
