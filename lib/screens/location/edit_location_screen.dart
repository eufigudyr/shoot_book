import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/widgets/buttons/save_changes_button.dart';
import '../../core/widgets/forms/forms_screen_layout.dart';
import '../../core/widgets/inputs/photo_input.dart';
import '../../core/widgets/inputs/def_text_field.dart';
import '../../core/widgets/forms/delete_confirm_form.dart';
import '../../core/widgets/buttons/cancel_button.dart';
import '../../core/widgets/buttons/delete_button.dart';
import '../../core/providers/location_provider.dart';
import '../../core/models/location_model.dart';

class EditLocationScreen extends StatefulWidget {
  final int locationIndex;
  final LocationModel locationData;

  const EditLocationScreen({
    super.key,
    required this.locationData,
    required this.locationIndex,
  });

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
    _nameController = TextEditingController(text: widget.locationData.title);
    _addressController = TextEditingController(
      text: widget.locationData.subtitle,
    );
    _notesController = TextEditingController(text: widget.locationData.notes);
    _imageUrl = widget.locationData.imageUrl.isNotEmpty
        ? widget.locationData.imageUrl
        : null;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _addressController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _saveChanges() async {
    final updatedLocation = LocationModel(
      id: widget.locationData.id,
      title: _nameController.text,
      subtitle: _addressController.text,
      notes: _notesController.text,
      imageUrl: _imageUrl ?? '',
    );

    try {
      await context.read<LocationProvider>().updateLocation(
        widget.locationIndex,
        updatedLocation,
      );
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not update location: $error')),
      );
      return;
    }

    if (!mounted) return;
    Navigator.pop(context);
  }

  void _deleteLocation() {
    context.read<LocationProvider>().deleteLocation(widget.locationIndex);
    Navigator.pop(context);
  }

  void _showDeleteDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return DeleteConfirmationDialog(
          title: 'Delete this location?',
          description: 'This action cannot be undone. The location will be permanently removed from your list.',
          itemName: _nameController.text.isEmpty
              ? 'Unnamed location'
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
      title: 'Edit Location',
      activeSidebarIndex: 2,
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
            folder: 'locations',
            onImageUploaded: (imageUrl) => setState(() => _imageUrl = imageUrl),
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
