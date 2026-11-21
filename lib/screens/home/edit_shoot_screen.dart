
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/theme/colors.dart';
import '../../core/widgets/forms/forms_screen_layout.dart';
import '../../core/widgets/inputs/def_text_field.dart';
import '../../core/widgets/buttons/cancel_button.dart';
import '../../core/widgets/buttons/save_button.dart';
import '../../core/widgets/buttons/delete_button.dart';
import '../../core/widgets/buttons/add_entity_button.dart';
import '../../core/widgets/inputs/moodboard_uploader.dart';
import '../../core/widgets/forms/delete_confirm_form.dart';
import '../../core/widgets/inputs/time_frame_picker.dart';

import '../../core/models/shoot_model.dart';
import '../../core/providers/shoot_provider.dart';

import '../../core/widgets/inputs/entity_picker.dart';

import '../../core/providers/prop_provider.dart';
import '../../core/models/prop_model.dart';

import '../../core/providers/participant_provider.dart';
import '../../core/models/participant_model.dart';

import '../../core/providers/location_provider.dart';
import '../../core/models/location_model.dart';

class EditShootScreen extends StatefulWidget {
  final ShootModel shoot;

  const EditShootScreen({
    super.key,
    required this.shoot,
  });

  @override
  State<EditShootScreen> createState() =>
      _EditShootScreenState();
}

class _EditShootScreenState extends State<EditShootScreen> {
  late TextEditingController _titleController;
  late TextEditingController _typeController;
  late TextEditingController _timeController;
  late TextEditingController _notesController;

  late DateTime _selectedDate;

  late List<String> _moodboardImages;
  late List<String> _locations;
  late List<String> _participants;
  late List<String> _props;

  @override
  void initState() {
    super.initState();

    final shoot = widget.shoot;

    _titleController =
        TextEditingController(text: shoot.title);

    _typeController =
        TextEditingController(text: shoot.type);

    _timeController =
        TextEditingController(text: shoot.timeFrame);

    _notesController =
        TextEditingController(text: shoot.notes);

    _selectedDate = shoot.date;

    _moodboardImages =
        List<String>.from(shoot.moodboardImages);

    _locations = List<String>.from(shoot.locations);
    _participants = List<String>.from(shoot.participants);
    _props = List<String>.from(shoot.props);
  }

  @override
  void dispose() {
    _titleController.dispose();
    _typeController.dispose();
    _timeController.dispose();
    _notesController.dispose();

    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );

    if (picked != null && mounted) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

    // Вибір локацій
  Future<void> _selectLocations() async {
    final provider = context.read<LocationProvider>();

    final selected = await showDialog<List<LocationModel>>(
      context: context,
      builder: (context) {
        return EntityPickerDialog<LocationModel>(
          title: 'Select Locations',
          items: provider.locations,
          initialSelected: provider.locations
              .where((location) => _locations.contains(location.title))
              .toList(),
          multiSelect: false,
          titleBuilder: (location) => location.title,
        );
      },
    );

    if (selected != null && mounted) {
      setState(() {
        _locations = selected.map((e) => e.title).toList();
      });
    }
  }

  // Вибір учасників
  Future<void> _selectParticipants() async {
    final provider = context.read<ParticipantProvider>();

    final selected = await showDialog<List<ParticipantModel>>(
      context: context,
      builder: (context) {
        return EntityPickerDialog<ParticipantModel>(
          title: 'Select Participants',
          items: provider.participants,
          initialSelected: provider.participants
          .where((participant) =>
              _participants.contains(participant.name))
          .toList(),
          multiSelect: true,
          titleBuilder: (participant) => participant.name,
        );
      },
    );

    if (selected != null && mounted) {
      setState(() {
        _participants = selected.map((e) => e.name).toList();
      });
    }
  }

  // Вибір реквізиту
  Future<void> _selectProps() async {
    final provider = context.read<PropProvider>();

    final selected = await showDialog<List<PropModel>>(
      context: context,
      builder: (context) {
        return EntityPickerDialog<PropModel>(
          title: 'Select Props',
          items: provider.props,
          initialSelected: provider.props
              .where((prop) => _props.contains(prop.title))
              .toList(),
          multiSelect: true,
          titleBuilder: (prop) => prop.title,
          subtitleBuilder: (prop) =>
              'Available quantity: ${prop.quantity}',
        );
      },
    );

    if (selected != null && mounted) {
      setState(() {
        _props = selected.map((e) => e.title).toList();
      });
    }
  }

  // Збереження змін
  Future<void> _saveShoot() async {
    if (_titleController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter shoot title'),
        ),
      );
      return;
    }

    final provider = context.read<ShootProvider>();

    final index = provider.shoots.indexWhere(
      (shoot) => shoot.id == widget.shoot.id,
    );

    if (index == -1) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Shoot not found'),
        ),
      );
      return;
    }

    final updatedShoot = ShootModel(
      id: widget.shoot.id,
      title: _titleController.text.trim(),
      type: _typeController.text.trim(),
      date: _selectedDate,
      timeFrame: _timeController.text.trim(),
      locations: _locations,
      participants: _participants,
      props: _props,
      notes: _notesController.text.trim(),
      moodboardImages: List.from(_moodboardImages),
    );

    await provider.updateShoot(index, updatedShoot);

    if (!mounted) return;

    Navigator.pop(context);
  }

  // Видалення
  Future<void> _deleteShoot(
    BuildContext dialogContext,
  ) async {
    final provider = context.read<ShootProvider>();

    final index = provider.shoots.indexWhere(
      (shoot) => shoot.id == widget.shoot.id,
    );

    if (index != -1) {
      await provider.deleteShoot(index);
    }

    if (!mounted) return;
    Navigator.pop(context);
  }

  void _showDeleteDialog() {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return DeleteConfirmationDialog(
          title: 'Delete this shoot?',
          description:
              'This action cannot be undone. '
              'The shoot will be permanently removed from your calendar.',
          itemName: _titleController.text.isEmpty
              ? 'Unnamed Shoot'
              : _titleController.text,
          onConfirm: () {
            _deleteShoot(dialogContext);
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return FormScreenLayout(
      title: 'Edit Shoot',
      activeSidebarIndex: 0,
      maxWidth: 1200,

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

          AppSaveButton(
            onPressed: _saveShoot,
          ),
        ],
      ),

      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Назва та тип
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: DefLabeledField(
                  label: 'Shoot Title',
                  hintText: 'Enter shoot title',
                  controller: _titleController,
                ),
              ),

              const SizedBox(width: 16),

              Expanded(
                child: DefLabeledField(
                  label: 'Shoot Type',
                  hintText: 'Enter shoot type',
                  controller: _typeController,
                ),
              ),
            ],
          ),

          // Дата та час
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: _pickDate,
                  child: AbsorbPointer(
                    child: DefLabeledField(
                      label: 'Date',
                      hintText: 'Select date',
                      controller: TextEditingController(
                        text: '${_selectedDate.day}.'
                            '${_selectedDate.month}.'
                            '${_selectedDate.year}',
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(width: 16),

              Expanded(
                child: TimeFramePicker(
                  initialValue: _timeController.text,
                  onChanged: (value) {
                    _timeController.text = value;
                  },
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          // Пов'язані сутності
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: AddEntityButton(
                  label: 'Location',
                  selectedItems: _locations,
                  onTap: _selectLocations,
                ),
              ),

              const SizedBox(width: 16),

              Expanded(
                child: AddEntityButton(
                  label: 'Participants',
                  selectedItems: _participants,
                  onTap: _selectParticipants,
                ),
              ),

              const SizedBox(width: 16),

              Expanded(
                child: AddEntityButton(
                  label: 'Props',
                  selectedItems: _props,
                  onTap: _selectProps,
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          // Нотатки
          DefLabeledField(
            label: 'Production Notes',
            hintText: 'Outline the vision, wardrobe, setup timings, and gear requirements...',
            controller: _notesController,
            maxLines: 4,
          ),

          const SizedBox(height: 16),

          // Moodboard
          const Text(
            'Reference Images Moodboard',
            style: TextStyle(
              fontWeight: FontWeight.w700,
              color: AppColors.textMain,
              fontSize: 14,
            ),
          ),

          const SizedBox(height: 8),

          MoodboardUploader(
            imageUrls: _moodboardImages,

            onAddTap: () {
              setState(() {
                _moodboardImages.add(
                  'https://images.unsplash.com/photo-1513694203232-719a280e022f?q=80&w=200&auto=format&fit=crop',
                );
              });
            },

            onRemove: (index) {
              setState(() {
                _moodboardImages.removeAt(index);
              });
            },
          ),
        ],
      ),
    );
  }
}
