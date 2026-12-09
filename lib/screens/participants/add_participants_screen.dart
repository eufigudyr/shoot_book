import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/widgets/forms/forms_screen_layout.dart';
import '../../core/widgets/inputs/photo_input.dart';
import '../../core/widgets/inputs/role_dropdown.dart';
import '../../core/widgets/inputs/def_text_field.dart';
import '../../core/widgets/buttons/cancel_button.dart';
import '../../core/widgets/buttons/save_button.dart';

import '../../core/models/participant_model.dart';
import '../../core/providers/participant_provider.dart';

class AddParticipantScreen extends StatefulWidget {
  const AddParticipantScreen({super.key});

  @override
  State<AddParticipantScreen> createState() => _AddParticipantScreenState();
}

class _AddParticipantScreenState extends State<AddParticipantScreen> {
  final _nameController = TextEditingController();
  final _contactController = TextEditingController();
  final _notesController = TextEditingController();

  String? _selectedRole;
  String? _imageUrl;

  final List<String> _roles = [
    'Model',
    'Stylist',
    'Photographer',
    'Assistant',
    'Makeup Artist',
  ];

  @override
  void dispose() {
    _nameController.dispose();
    _contactController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _saveParticipant() async {
    final newParticipant = ParticipantModel(
      name: _nameController.text,
      role: _selectedRole ?? '',
      contactInfo: _contactController.text,
      notes: _notesController.text,
      imageUrl: _imageUrl ?? '',
    );

    try {
      await context.read<ParticipantProvider>().addParticipant(newParticipant);
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not save participant: $error')),
      );
      return;
    }
    if (!mounted) return;
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return FormScreenLayout(
      title: 'Add Participant',
      activeSidebarIndex: 3,

      footer: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          AppCancelButton(onPressed: () => Navigator.pop(context)),
          AppSaveButton(onPressed: _saveParticipant),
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
