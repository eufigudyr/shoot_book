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
import '../../core/helpers/entity_reference_helper.dart';

import '../../core/widgets/inputs/entity_picker.dart';

import '../../core/providers/prop_provider.dart';
import '../../core/models/prop_model.dart';

import '../../core/providers/participant_provider.dart';
import '../../core/models/participant_model.dart';

import '../../core/providers/location_provider.dart';
import '../../core/models/location_model.dart';

class EditShootScreen extends StatefulWidget {
  final ShootModel shoot;

  const EditShootScreen({super.key, required this.shoot});

  @override
  State<EditShootScreen> createState() => _EditShootScreenState();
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
  late List<String> _locationIds;
  late List<String> _participantIds;
  late List<String> _propIds;

  @override
  void initState() {
    super.initState();

    final shoot = widget.shoot;

    _titleController = TextEditingController(text: shoot.title);

    _typeController = TextEditingController(text: shoot.type);

    _timeController = TextEditingController(text: shoot.timeFrame);

    _notesController = TextEditingController(text: shoot.notes);

    _selectedDate = shoot.date;

    _moodboardImages = List<String>.from(shoot.moodboardImages);

    _locations = List<String>.from(shoot.locations);
    _participants = List<String>.from(shoot.participants);
    _props = List<String>.from(shoot.props);
    _locationIds = List<String>.from(shoot.locationIds);
    _participantIds = List<String>.from(shoot.participantIds);
    _propIds = List<String>.from(shoot.propIds);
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
              .where(
                (location) => _locationIds.isNotEmpty
                    ? _locationIds.contains(location.id)
                    : _locations.contains(location.title),
              )
              .toList(),
          multiSelect: false,
          titleBuilder: (location) => location.title,
        );
      },
    );

    if (selected != null && mounted) {
      setState(() {
        _locations = selected.map((e) => e.title).toList();
        _locationIds = selected.map((e) => e.id).toList();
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
              .where(
                (participant) => _participantIds.isNotEmpty
                    ? _participantIds.contains(participant.id)
                    : _participants.contains(participant.name),
              )
              .toList(),
          multiSelect: true,
          titleBuilder: (participant) => participant.name,
        );
      },
    );

    if (selected != null && mounted) {
      setState(() {
        _participants = selected.map((e) => e.name).toList();
        _participantIds = selected.map((e) => e.id).toList();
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
              .where(
                (prop) => _propIds.isNotEmpty
                    ? _propIds.contains(prop.id)
                    : _props.contains(prop.title),
              )
              .toList(),
          multiSelect: true,
          titleBuilder: (prop) => prop.title,
          subtitleBuilder: (prop) => 'Available quantity: ${prop.quantity}',
        );
      },
    );

    if (selected != null && mounted) {
      setState(() {
        _props = selected.map((e) => e.title).toList();
        _propIds = selected.map((e) => e.id).toList();
      });
    }
  }

  // Збереження змін
  Future<void> _saveShoot() async {
    if (_titleController.text.trim().isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Please enter shoot title')));
      return;
    }

    final provider = context.read<ShootProvider>();

    final index = provider.shoots.indexWhere(
      (shoot) => shoot.id == widget.shoot.id,
    );

    if (index == -1) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Shoot not found')));
      return;
    }

    final locationProvider = context.read<LocationProvider>();
    final participantProvider = context.read<ParticipantProvider>();
    final propProvider = context.read<PropProvider>();

    final selectedLocations = _locationIds.isNotEmpty
        ? locationProvider.locations
              .where((location) => _locationIds.contains(location.id))
              .toList()
        : locationProvider.locations
              .where((location) => _locations.contains(location.title))
              .toList();
    final selectedParticipants = _participantIds.isNotEmpty
        ? participantProvider.participants
              .where((participant) => _participantIds.contains(participant.id))
              .toList()
        : participantProvider.participants
              .where((participant) => _participants.contains(participant.name))
              .toList();
    final selectedProps = _propIds.isNotEmpty
        ? propProvider.props
              .where((prop) => _propIds.contains(prop.id))
              .toList()
        : propProvider.props
              .where((prop) => _props.contains(prop.title))
              .toList();

    final updatedShoot = ShootModel(
      id: widget.shoot.id,
      title: _titleController.text.trim(),
      type: _typeController.text.trim(),
      date: _selectedDate,
      timeFrame: _timeController.text.trim(),
      locations: selectedLocations.map((location) => location.title).toList(),
      participants: selectedParticipants
          .map((participant) => participant.name)
          .toList(),
      props: selectedProps.map((prop) => prop.title).toList(),
      locationIds: selectedLocations.map((location) => location.id).toList(),
      participantIds: selectedParticipants
          .map((participant) => participant.id)
          .toList(),
      propIds: selectedProps.map((prop) => prop.id).toList(),
      notes: _notesController.text.trim(),
      moodboardImages: List.from(_moodboardImages),
    );

    try {
      await provider.updateShoot(index, updatedShoot);
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Could not update shoot: $error')));
      return;
    }

    if (!mounted) return;

    Navigator.pop(context);
  }

  // Видалення
  Future<void> _deleteShoot(BuildContext dialogContext) async {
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
    final currentLocations = context.watch<LocationProvider>().locations;
    final currentParticipants = context
        .watch<ParticipantProvider>()
        .participants;
    final currentProps = context.watch<PropProvider>().props;

    final locationLabels = resolveEntityLabels(
      entities: currentLocations,
      selectedIds: _locationIds,
      legacyNames: _locations,
      idOf: (location) => location.id,
      labelOf: (location) => location.title,
    );
    final participantLabels = resolveEntityLabels(
      entities: currentParticipants,
      selectedIds: _participantIds,
      legacyNames: _participants,
      idOf: (participant) => participant.id,
      labelOf: (participant) => participant.name,
    );
    final propLabels = resolveEntityLabels(
      entities: currentProps,
      selectedIds: _propIds,
      legacyNames: _props,
      idOf: (prop) => prop.id,
      labelOf: (prop) => prop.title,
    );

    return FormScreenLayout(
      title: 'Edit Shoot',
      activeSidebarIndex: 0,
      maxWidth: 1200,

      footer: Row(
        children: [
          AppDeleteButton(onPressed: _showDeleteDialog),

          const Spacer(),

          AppCancelButton(onPressed: () => Navigator.pop(context)),

          const SizedBox(width: 16),

          AppSaveButton(onPressed: _saveShoot),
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
                        text:
                            '${_selectedDate.day}.'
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
                  selectedItems: locationLabels,
                  onTap: _selectLocations,
                ),
              ),

              const SizedBox(width: 16),

              Expanded(
                child: AddEntityButton(
                  label: 'Participants',
                  selectedItems: participantLabels,
                  onTap: _selectParticipants,
                ),
              ),

              const SizedBox(width: 16),

              Expanded(
                child: AddEntityButton(
                  label: 'Props',
                  selectedItems: propLabels,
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
            onImageAdded: (imageUrl) =>
                setState(() => _moodboardImages.add(imageUrl)),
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
