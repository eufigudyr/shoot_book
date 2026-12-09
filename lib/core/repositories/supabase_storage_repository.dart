import 'dart:io';

import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/entity_id.dart';

class SupabaseStorageRepository {
  final SupabaseClient _supabase = Supabase.instance.client;

  Future<String> uploadFile({
    required String folder,
    required File file,
    required String userId,
  }) async {
    final originalName = Uri.file(file.path).pathSegments.last;
    final extensionIndex = originalName.lastIndexOf('.');
    final extension = extensionIndex == -1
        ? ''
        : originalName.substring(extensionIndex);
    final fileName = '${generateEntityId()}$extension';
    final path = '$userId/$folder/$fileName';

    await _supabase.storage
        .from('shootbook-images')
        .upload(
          path,
          file,
          fileOptions: const FileOptions(cacheControl: '3600', upsert: false),
        );

    return _supabase.storage.from('shootbook-images').getPublicUrl(path);
  }
}
