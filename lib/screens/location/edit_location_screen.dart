import 'package:flutter/material.dart';
import 'package:shoot_book/core/widgets/buttons/cancel_button.dart';
import 'package:shoot_book/core/widgets/buttons/delete_button.dart';
import '../../core/widgets/buttons/save_changes_button.dart';
import '../../core/widgets/forms/forms_screen_layout.dart';
import '../../core/widgets/inputs/photo_input.dart';
import '../../core/widgets/inputs/def_text_field.dart';
import '../../core/widgets/forms/delete_confirm_form.dart';

class EditLocationScreen extends StatefulWidget {
  final Map<String, dynamic> locationData;
  const EditLocationScreen({super.key, required this.locationData});

  @override
  State<EditLocationScreen> createState() => _EditLocationScreenState();
}

class _EditLocationScreenState extends State<EditLocationScreen> {
  late TextEditingController _nameController;
  late TextEditingController _addressController;
  late TextEditingController _notesController;
  late String? _imageUrl;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.locationData['title']);
    _addressController = TextEditingController(text: widget.locationData['subtitle']);
    _notesController = TextEditingController(text: widget.locationData['extraInfo']);
    _imageUrl = widget.locationData['imageUrl'];
  }

  @override
  void dispose() {
    _nameController.dispose();
    _addressController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  void _saveChanges() {
    // TODO: Логіка збереження
    Navigator.pop(context);
  }

  
  void _showDeleteDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return DeleteConfirmationDialog(
          title: 'Delete this location?',
          description: 'This action cannot be undone. The location will be permanently removed from your list.',
          itemName: _nameController.text.isEmpty ? 'Unnamed location' : _nameController.text,
          onConfirm: () {
            // TODO: Логіка видалення 
            Navigator.pop(context);
          },
        );
      },
    );
  }


  @override
  Widget build(BuildContext context) {
    return FormScreenLayout(
      title: 'Edit Location',
      activeSidebarIndex: 2,
      footer: Row(
        children: [
  
          AppDeleteButton(
            onPressed: _showDeleteDialog,
          ),
          const Spacer(),

          AppCancelButton(
            onPressed: () => Navigator.pop(context),
          ),
          const SizedBox(width: 16),
          
          AppSaveChangesButton(
            onPressed: _saveChanges,
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DefLabeledField(
            label: 'Location name',
            hintText: 'Enter location name',
            controller: _nameController,
          ),
          DefLabeledField(
            label: 'Address',
            hintText: 'Enter address',
            controller: _addressController,
          ),
          PhotoUploadField(
            imageUrl: _imageUrl,
            onTap: () {
              // TODO: Логіка вибору нового фото
            },
            onRemove: () {
              setState(() {
                _imageUrl = null;
              });
            },
          ),
          DefLabeledField(
            label: 'Notes',
            hintText: 'Add any notes about this location...',
            controller: _notesController,
            maxLines: 4,
          ),
        ],
      ),
    );
  }
}