import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/widgets/buttons/cancel_button.dart';
import '../../core/widgets/buttons/delete_button.dart';
import '../../core/widgets/buttons/save_changes_button.dart';
import '../../core/widgets/forms/forms_screen_layout.dart';
import '../../core/widgets/forms/delete_confirm_form.dart';
import '../../core/widgets/inputs/photo_input.dart';
import '../../core/widgets/inputs/def_text_field.dart';
import '../../core/widgets/inputs/role_dropdown.dart';

import '../../core/models/participant_model.dart';
import '../../core/providers/participant_provider.dart';

class EditParticipantScreen extends StatefulWidget {
  final int participantIndex;
  final ParticipantModel participantData;

  const EditParticipantScreen({
    super.key,
    required this.participantData,
    required this.participantIndex,
  });

  @override
  State<EditParticipantScreen> createState() => _EditParticipantScreenState();
}

class _EditParticipantScreenState extends State<EditParticipantScreen> {
  late TextEditingController _nameController;
  late TextEditingController _contactController;
  late TextEditingController _notesController;

  late String? _selectedRole;
  late String? _imageUrl;

  final List<String> _roles = [
    'Model',
    'Stylist',
    'Photographer',
    'Assistant',
    'Makeup Artist',
  ];

  @override
  void initState() {
    super.initState();

    _nameController = TextEditingController(text: widget.participantData.name);

    _contactController = TextEditingController(
      text: widget.participantData.contactInfo,
    );

    _notesController = TextEditingController(
      text: widget.participantData.notes,
    );

    _selectedRole = widget.participantData.role;

    _imageUrl = widget.participantData.imageUrl.isNotEmpty
        ? widget.participantData.imageUrl
        : null;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _contactController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _saveChanges() async {
    final updatedParticipant = ParticipantModel(
      id: widget.participantData.id,
      name: _nameController.text,
      role: _selectedRole ?? '',
      contactInfo: _contactController.text,
      notes: _notesController.text,
      imageUrl: _imageUrl ?? '',
    );

    try {
      await context.read<ParticipantProvider>().updateParticipant(
        widget.participantIndex,
        updatedParticipant,
      );
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not update participant: $error')),
      );
      return;
    }

    if (!mounted) return;
    Navigator.pop(context);
  }

  void _deleteParticipant() {
    context.read<ParticipantProvider>().deleteParticipant(
      widget.participantIndex,
    );

    Navigator.pop(context);
  }

  void _showDeleteDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return DeleteConfirmationDialog(
          title: 'Delete this participant?',
          description: 'This action cannot be undone. The participant will be permanently removed from your list.',
          itemName: _nameController.text.isEmpty
              ? 'Unnamed Participant'
              : _nameController.text,
          onConfirm: _deleteParticipant,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return FormScreenLayout(
      title: 'Edit Participant',
      activeSidebarIndex: 3,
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
            label: 'Participant Name',
            hintText: 'Enter participant name',
            controller: _nameController,
          ),

          RoleDropdownField(
            value: _selectedRole,
            items: _roles,
            onChanged: (value) {
              setState(() {
                _selectedRole = value;
              });
            },
          ),

          DefLabeledField(
            label: 'Contact Information',
            hintText: 'Phone number or email',
            controller: _contactController,
          ),

          PhotoUploadField(
            imageUrl: _imageUrl,
            folder: 'participants',
            onImageUploaded: (imageUrl) => setState(() => _imageUrl = imageUrl),
            onRemove: () {
              setState(() {
                _imageUrl = null;
              });
            },
          ),

          DefLabeledField(
            label: 'Notes',
            hintText: 'Add any notes...',
            controller: _notesController,
            maxLines: 4,
          ),
        ],
      ),
    );
  }
}
