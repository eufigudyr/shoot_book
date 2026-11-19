import 'package:flutter/material.dart';
import '../../core/widgets/forms/forms_screen_layout.dart';
import '../../core/widgets/inputs/photo_input.dart';
import '../../core/widgets/inputs/role_dropdown.dart';
import '../../core/widgets/inputs/def_text_field.dart';
import '../../core/widgets/buttons/cancel_button.dart';
import '../../core/widgets/buttons/save_button.dart';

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

  @override
  Widget build(BuildContext context) {
    return FormScreenLayout(
      title: 'Add Participant',
      activeSidebarIndex: 3,
      footer: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          AppCancelButton(
            onPressed: () => Navigator.pop(context),
          ),
          AppSaveButton(
            onPressed: () {
              // TODO: Збереження учасника
            },
          ),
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
          onChanged: (newValue) {
            setState(() {
              _selectedRole = newValue;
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
            onTap: () {
              // TODO: Логіка вибору фото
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