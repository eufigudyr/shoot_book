import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/theme/colors.dart';
import '../../core/widgets/forms/forms_screen_layout.dart';
import '../../core/widgets/inputs/def_text_field.dart';
import '../../core/widgets/buttons/cancel_button.dart';
import '../../core/widgets/buttons/save_button.dart';
import '../../core/widgets/buttons/add_entity_button.dart';
import '../../core/widgets/inputs/moodboard_uploader.dart';
import '../../core/widgets/inputs/entity_picker.dart';
import '../../core/widgets/inputs/time_frame_picker.dart';

import '../../core/providers/prop_provider.dart';
import '../../core/models/prop_model.dart';

import '../../core/providers/participant_provider.dart';

import 'package:shoot_book/core/models/participant_model.dart';

import '../../core/providers/location_provider.dart';
import '../../core/models/location_model.dart';

import '../../core/models/shoot_model.dart';
import '../../core/providers/shoot_provider.dart';
import '../../core/helpers/entity_reference_helper.dart';

class AddShootScreen extends StatefulWidget {
  const AddShootScreen({super.key});

  @override
  State<AddShootScreen> createState() => _AddShootScreenState();
}

class _AddShootScreenState extends State<AddShootScreen> {
  final _titleController = TextEditingController();
  final _typeController = TextEditingController();
  final _timeController = TextEditingController();
  final _notesController = TextEditingController();

  DateTime _selectedDate = DateTime.now();
  final List<String> _moodboardImages = [];

  List<String> _selectedPropIds = [];
  List<String> _selectedLocationIds = [];
  List<String> _selectedParticipantIds = [];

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

  Future<void> _selectProps() async {
    final propProvider = context.read<PropProvider>();

    final selected = await showDialog<List<PropModel>>(
      context: context,
      builder: (context) {
        return EntityPickerDialog<PropModel>(
          title: 'Select Props',
          items: propProvider.props,
          initialSelected: propProvider.props
              .where((prop) => _selectedPropIds.contains(prop.id))
              .toList(),
          multiSelect: true,

          titleBuilder: (prop) => prop.title,

          subtitleBuilder: (prop) => 'Available quantity: ${prop.quantity}',
        );
      },
    );

    if (selected != null && mounted) {
      setState(() {
        _selectedPropIds = selected.map((prop) => prop.id).toList();
      });
    }
  }

  Future<void> _selectParticipants() async {
    final participantProvider = context.read<ParticipantProvider>();

    final selected = await showDialog<List<ParticipantModel>>(
      context: context,
      builder: (context) {
        return EntityPickerDialog<ParticipantModel>(
          title: 'Select Participants',
          items: participantProvider.participants,
          initialSelected: participantProvider.participants
              .where(
                (participant) =>
                    _selectedParticipantIds.contains(participant.id),
              )
              .toList(),
          multiSelect: true,
          titleBuilder: (part) => part.name,
        );
      },
    );
    if (selected != null && mounted) {
      setState(() {
        _selectedParticipantIds = selected
            .map((participant) => participant.id)
            .toList();
      });
    }
  }

  Future<void> _selectLocations() async {
    final provider = context.read<LocationProvider>();

    final selected = await showDialog<List<LocationModel>>(
      context: context,
      builder: (context) {
        return EntityPickerDialog<LocationModel>(
          title: 'Select Locations',
          items: provider.locations,
          initialSelected: provider.locations
              .where((location) => _selectedLocationIds.contains(location.id))
              .toList(),
          multiSelect: false,
          titleBuilder: (location) => location.title,
        );
      },
    );

    if (selected != null && mounted) {
      setState(() {
        _selectedLocationIds = selected.map((location) => location.id).toList();
      });
    }
  }

  Future<void> _saveShoot() async {
    if (_titleController.text.trim().isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Please enter shoot title')));
      return;
    }

    final selectedLocations = context
        .read<LocationProvider>()
        .locations
        .where((location) => _selectedLocationIds.contains(location.id))
        .toList();
    final selectedParticipants = context
        .read<ParticipantProvider>()
        .participants
        .where(
          (participant) => _selectedParticipantIds.contains(participant.id),
        )
        .toList();
    final selectedProps = context
        .read<PropProvider>()
        .props
        .where((prop) => _selectedPropIds.contains(prop.id))
        .toList();

    final newShoot = ShootModel(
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
      await context.read<ShootProvider>().addShoot(newShoot);
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Could not save shoot: $error')));
      return;
    }

    if (!mounted) return;

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final locations = context.watch<LocationProvider>().locations;
    final participants = context.watch<ParticipantProvider>().participants;
    final props = context.watch<PropProvider>().props;
    final selectedLocationLabels = resolveEntityLabels(
      entities: locations,
      selectedIds: _selectedLocationIds,
      legacyNames: const [],
      idOf: (location) => location.id,
      labelOf: (location) => location.title,
    );
    final selectedParticipantLabels = resolveEntityLabels(
      entities: participants,
      selectedIds: _selectedParticipantIds,
      legacyNames: const [],
      idOf: (participant) => participant.id,
      labelOf: (participant) => participant.name,
    );
    final selectedPropLabels = resolveEntityLabels(
      entities: props,
      selectedIds: _selectedPropIds,
      legacyNames: const [],
      idOf: (prop) => prop.id,
      labelOf: (prop) => prop.title,
    );

    return FormScreenLayout(
      title: 'Schedule New Shoot',
      activeSidebarIndex: 0,
      maxWidth: 1200,
      footer: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          AppSaveButton(onPressed: _saveShoot),
          const SizedBox(width: 16),
          AppCancelButton(onPressed: () => Navigator.pop(context)),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Назва та Тип
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: DefLabeledField(
                  label: 'Shoot Title',
                  hintText: 'e.g. Vintage Streetwear Session',
                  controller: _titleController,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: DefLabeledField(
                  label: 'Shoot Type',
                  hintText: 'e.g. Portrait',
                  controller: _typeController,
                ),
              ),
            ],
          ),

          // Дата та Час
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

          // Локація, Учасники, Реквізит
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: AddEntityButton(
                  label: 'Location',
                  selectedItems: selectedLocationLabels,
                  onTap: _selectLocations,
                ),
              ),
              const SizedBox(width: 16),

              // Учасники
              Expanded(
                child: AddEntityButton(
                  label: 'Participants',
                  selectedItems: selectedParticipantLabels,
                  onTap: _selectParticipants,
                ),
              ),
              const SizedBox(width: 16),

              // Реквізити
              Expanded(
                child: AddEntityButton(
                  label: 'Props',
                  selectedItems: selectedPropLabels,
                  onTap: _selectProps,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Production Notes
          DefLabeledField(
            label: 'Production Notes',
            hintText: 'Outline the vision, wardrobe, setup timings, and gear requirements...',
            controller: _notesController,
            maxLines: 4,
          ),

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
