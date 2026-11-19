import 'package:flutter/material.dart';
import '../../core/widgets/forms/forms_screen_layout.dart';
import '../../core/widgets/forms/delete_confirm_form.dart';
import '../../core/widgets/inputs/photo_input.dart';
import '../../core/widgets/inputs/quantity_input.dart';
import '../../core/widgets/inputs/def_text_field.dart';
import '../../core/widgets/buttons/cancel_button.dart';
import '../../core/widgets/buttons/save_changes_button.dart';
import '../../core/widgets/buttons/delete_button.dart';

class EditPropScreen extends StatefulWidget {
  final Map<String, dynamic> propData;
  const EditPropScreen({super.key, required this.propData});

  @override
  State<EditPropScreen> createState() => _EditPropScreenState();
}

class _EditPropScreenState extends State<EditPropScreen> {
  late TextEditingController _nameController;
  late TextEditingController _notesController;
  late int _quantity;
  late String? _imageUrl;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.propData['title']);
    _notesController = TextEditingController(text: widget.propData['description']);
    _quantity = widget.propData['quantity'];
    _imageUrl = widget.propData['imageUrl'];
  }

  @override
  void dispose() {
    _nameController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  void _showDeleteDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return DeleteConfirmationDialog(
          title: 'Delete this prop?',
          description: 'This action cannot be undone. The prop will be permanently removed from your list.',
          itemName: _nameController.text.isEmpty ? 'Unnamed Prop' : _nameController.text,
          onConfirm: () {
            // TODO: Логіка видалення
            Navigator.pop(context);
          },
        );
      },
    );
  }

  void _saveChanges() {
    final updatedData = {
      'title': _nameController.text,
      'description': _notesController.text,
      'quantity': _quantity,
      'imageUrl': _imageUrl,
    };

    Navigator.pop(context, updatedData);
  }

  @override
  Widget build(BuildContext context) {
    return FormScreenLayout(
      title: 'Edit Prop',
      activeSidebarIndex: 1,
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
            onPressed: _saveChanges, // Збереження
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DefLabeledField(
            label: 'Prop Name',
            hintText: 'Enter prop name',
            controller: _nameController,
          ),
          QuantityInput(
            quantity: _quantity,
            onChanged: (val) => setState(() => _quantity = val),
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
            hintText: 'Add any notes about this prop...',
            controller: _notesController,
            maxLines: 4, 
          ),
        ],
      ),
    );
  }
}