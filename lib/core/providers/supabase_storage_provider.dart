import 'dart:io';

import 'package:flutter/foundation.dart';

import '../repositories/supabase_storage_repository.dart';

class SupabaseStorageProvider extends ChangeNotifier {
  final SupabaseStorageRepository _repository = SupabaseStorageRepository();

  String? _userId;
  int _activeUploads = 0;

  bool get isUploading => _activeUploads > 0;

  void setUserId(String? userId) {
    _userId = userId;
  }

  Future<String> uploadFile({
    required String folder,
    required File file,
  }) async {
    final userId = _userId;
    if (userId == null) {
      throw StateError('A signed-in user is required to upload files.');
    }

    _activeUploads++;
    notifyListeners();
    try {
      return await _repository.uploadFile(
        folder: folder,
        file: file,
        userId: userId,
      );
    } finally {
      _activeUploads--;
      notifyListeners();
    }
  }
}
