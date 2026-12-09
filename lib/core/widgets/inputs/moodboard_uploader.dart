import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

import '../../providers/supabase_storage_provider.dart';
import '../../../core/theme/colors.dart';

class MoodboardUploader extends StatefulWidget {
  final List<String> imageUrls;
  final ValueChanged<String> onImageAdded;
  final Function(int index) onRemove;

  const MoodboardUploader({
    super.key,
    required this.imageUrls,
    required this.onImageAdded,
    required this.onRemove,
  });

  @override
  State<MoodboardUploader> createState() => _MoodboardUploaderState();
}

class _MoodboardUploaderState extends State<MoodboardUploader> {
  bool _isUploading = false;

  Future<void> _pickAndUpload() async {
    if (_isUploading) return;

    try {
      final pickedImage = await ImagePicker().pickImage(
        source: ImageSource.gallery,
      );
      if (pickedImage == null || !mounted) return;

      setState(() => _isUploading = true);
      final imageUrl = await context.read<SupabaseStorageProvider>().uploadFile(
        folder: 'moodboards',
        file: File(pickedImage.path),
      );
      if (mounted) widget.onImageAdded(imageUrl);
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Photo upload failed: $error')));
    } finally {
      if (mounted) setState(() => _isUploading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: [
        ...List.generate(widget.imageUrls.length, (index) {
          return Stack(
            children: [
              Container(
                width: 120,
                height: 100,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  image: DecorationImage(
                    image: NetworkImage(widget.imageUrls[index]),
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              // Хрестик для видалення
              Positioned(
                top: 0,
                right: 0,
                child: GestureDetector(
                  onTap: () => widget.onRemove(index),
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(color: Colors.black26, blurRadius: 4),
                      ],
                    ),
                    child: const Icon(
                      Icons.close,
                      size: 14,
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ),
            ],
          );
        }),

        GestureDetector(
          onTap: _isUploading ? null : _pickAndUpload,
          child: Container(
            width: 120,
            height: 100,
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: AppColors.primary.withValues(alpha: 0.3),
                style: BorderStyle.solid,
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (_isUploading)
                  const CircularProgressIndicator()
                else ...[
                  const Icon(
                    Icons.camera_alt_outlined,
                    color: AppColors.primary,
                    size: 28,
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    '+ Add Photo',
                    style: TextStyle(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}
