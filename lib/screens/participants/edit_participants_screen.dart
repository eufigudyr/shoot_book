import 'package:flutter/material.dart';
import '../../core/widgets/buttons/cancel_button.dart';
import '../../core/widgets/buttons/delete_button.dart';
import '../../core/widgets/buttons/save_changes_button.dart';
import '../../core/widgets/forms/forms_screen_layout.dart';
import '../../core/widgets/inputs/photo_input.dart';
import '../../core/widgets/inputs/def_text_field.dart';
import '../../core/widgets/forms/delete_confirm_form.dart';
import '../../core/widgets/inputs/role_dropdown.dart';

class EditParticipantScreen extends StatefulWidget {
  final Map<String, dynamic> participantData;
  const EditParticipantScreen({super.key, required this.participantData});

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
    _nameController = TextEditingController(text: widget.participantData['name']);
    _contactController = TextEditingController(text: widget.participantData['contact']);
    _notesController = TextEditingController(text: widget.participantData['description']);
    _selectedRole = widget.participantData['role'];
    _imageUrl = widget.participantData['imageUrl'];
  }

  @override
  void dispose() {
    _nameController.dispose();
    _contactController.dispose();
    _notesController.dispose();
    super.dispose();
  }

   void _showDeleteDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return DeleteConfirmationDialog(
          title: 'Delete this participant?',
          description: 'This action cannot be undone. The participant will be permanently removed from your list.',
          itemName: _nameController.text.isEmpty ? 'Unnamed Participant' : _nameController.text,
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
      title: 'Edit Participant',
      activeSidebarIndex: 3,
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
            onPressed: () {
              // TODO: Логіка збереження
              Navigator.pop(context);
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
            hintText: 'Add any notes...',
            controller: _notesController,
            maxLines: 4,
          ),
        ],
      ),
    );
  }

}