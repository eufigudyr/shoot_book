import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/widgets/forms/forms_screen_layout.dart';
import '../../core/widgets/forms/delete_confirm_form.dart';
import '../../core/widgets/inputs/photo_input.dart';
import '../../core/widgets/inputs/quantity_input.dart';
import '../../core/widgets/inputs/def_text_field.dart';
import '../../core/widgets/buttons/cancel_button.dart';
import '../../core/widgets/buttons/save_changes_button.dart';
import '../../core/widgets/buttons/delete_button.dart';
import '../../core/providers/prop_provider.dart';
import '../../core/models/prop_model.dart';

class EditPropScreen extends StatefulWidget {
  final int propIndex;
  final PropModel propData;
  const EditPropScreen({
    super.key,
    required this.propData,
    required this.propIndex,
  });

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
    _nameController = TextEditingController(text: widget.propData.title);
    _notesController = TextEditingController(text: widget.propData.description);
    final quantity = widget.propData.quantity;
    _quantity = quantity.clamp(1, 999).toInt();
    _imageUrl = widget.propData.imageUrl.isNotEmpty
        ? widget.propData.imageUrl
        : null;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _saveChanges() async {
    final updatedProp = PropModel(
      id: widget.propData.id,
      title: _nameController.text,
      description: _notesController.text,
      quantity: _quantity,
      imageUrl: _imageUrl ?? '',
    );

    try {
      await context.read<PropProvider>().updateProp(
        widget.propIndex,
        updatedProp,
      );
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Could not update prop: $error')));
      return;
    }
    if (!mounted) return;
    Navigator.pop(context);
  }

  void _deleteLocation() {
    context.read<PropProvider>().deleteProp(widget.propIndex);
    Navigator.pop(context);
  }

  void _showDeleteDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return DeleteConfirmationDialog(
          title: 'Delete this prop?',
          description: 'This action cannot be undone. The prop will be permanently removed from your list.',
          itemName: _nameController.text.isEmpty
              ? 'Unnamed Prop'
              : _nameController.text,
          onConfirm: () {
            _deleteLocation();
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return FormScreenLayout(
      title: 'Edit Prop',
      activeSidebarIndex: 1,
      footer: Row(
        children: [
          AppDeleteButton(onPressed: _showDeleteDialog),
          const Spacer(),
          AppCancelButton(onPressed: () => Navigator.pop(context)),
          const SizedBox(width: 16),
          AppSaveChangesButton(onPressed: _saveChanges),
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
            folder: 'props',
            onImageUploaded: (imageUrl) => setState(() => _imageUrl = imageUrl),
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
