import 'dart:async';

import 'package:flutter/foundation.dart';

import '../models/prop_model.dart';
import '../services/firestore_service.dart';
import 'user_scoped_provider.dart';

class PropProvider extends UserScopedProvider {
  final FirestoreService _firestore = FirestoreService();
  StreamSubscription<List<PropModel>>? _subscription;

  List<PropModel> _props = [];
  bool _isLoading = false;

  List<PropModel> get props => _props;
  bool get isLoading => _isLoading;

  @override
  Future<void> onUserChanged() async {
    _props = [];
    _isLoading = false;
    notifyListeners();
    await loadProps();
  }

  Future<void> loadProps() async {
    final loadUserId = userId;
    final loadVersion = beginLoad();
    final previousSubscription = _subscription;
    _subscription = null;
    await previousSubscription?.cancel();
    if (!isCurrentLoad(loadVersion, loadUserId)) return;

    if (loadUserId == null) {
      _props = [];
      _isLoading = false;
      notifyListeners();
      return;
    }

    _isLoading = true;
    notifyListeners();
    _subscription = _firestore
        .getPropsStream(loadUserId)
        .listen(
          (props) {
            if (!isCurrentLoad(loadVersion, loadUserId)) return;
            _props = props;
            _isLoading = false;
            notifyListeners();
          },
          onError: (Object error) {
            if (!isCurrentLoad(loadVersion, loadUserId)) return;
            debugPrint('Помилка завантаження реквізиту: $error');
            _isLoading = false;
            notifyListeners();
          },
        );
  }

  Future<void> addProp(PropModel prop) async {
    await _firestore.addProp(_requireUserId(), prop);
  }

  Future<void> deleteProp(int index) async {
    if (index < 0 || index >= _props.length) return;
    await _firestore.deleteProp(_requireUserId(), _props[index].id);
  }

  Future<void> updateProp(int index, PropModel updatedProp) async {
    if (index < 0 || index >= _props.length) return;
    await _firestore.updateProp(
      _requireUserId(),
      _props[index].id,
      updatedProp,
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
      throw StateError('A signed-in user is required to modify props.');
    }
    return currentUserId;
  }
}
