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

  List<PropModel> _selectedProps = [];
  List<LocationModel> _selectedLocations = [];
  List<ParticipantModel> _selectedParticipants = [];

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
        initialSelected: _selectedProps,
        multiSelect: true,

        titleBuilder: (prop) => prop.title,

        subtitleBuilder: (prop) =>
            'Available quantity: ${prop.quantity}',
      );
    },
  );

    if (selected != null && mounted) {
      setState(() {
        _selectedProps = selected;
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
        initialSelected: _selectedParticipants,
        multiSelect: true,
        titleBuilder: (part) => part.name,
      );
    },
  );
    if (selected != null && mounted) {
      setState(() {
        _selectedParticipants = selected;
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
          initialSelected: _selectedLocations,
          multiSelect: false,
          titleBuilder: (location) => location.title,
        );
      },
    );

    if (selected != null && mounted) {
      setState(() {
        _selectedLocations = selected;
      });
    }
  }


  Future<void> _saveShoot() async {
    if (_titleController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter shoot title'),
        ),
      );
      return;
    }

    final newShoot = ShootModel(
      title: _titleController.text.trim(),
      type: _typeController.text.trim(),
      date: _selectedDate,
      timeFrame: _timeController.text.trim(),

      locations: _selectedLocations
          .map((e) => e.title)
          .toList(),

      participants: _selectedParticipants
          .map((e) => e.name)
          .toList(),

      props: _selectedProps
          .map((e) => e.title)
          .toList(),

      notes: _notesController.text.trim(),
      moodboardImages: List.from(_moodboardImages),
    );

    await context.read<ShootProvider>().addShoot(newShoot);

    if (!mounted) return;

    Navigator.pop(context);
  }


  @override
  Widget build(BuildContext context) {
    return FormScreenLayout(
      title: 'Schedule New Shoot',
      activeSidebarIndex: 0,
      maxWidth: 1200,
      footer: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          AppSaveButton(
            onPressed: _saveShoot,
          ),
          const SizedBox(width: 16),
          AppCancelButton(
            onPressed: () => Navigator.pop(context),
          ),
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

          // Локація, Учасники, Реквізит
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: AddEntityButton(
                  label: 'Location',
                  selectedItems: _selectedLocations
                      .map((e) => e.title)
                      .toList(),
                  onTap: _selectLocations,
                ),
              ),
              const SizedBox(width: 16),
              
              // Учасники
              Expanded(
                child: AddEntityButton(
                  label: 'Participants',
                  selectedItems: _selectedParticipants
                      .map((e) => e.name)
                      .toList(),
                  onTap: _selectParticipants,
                ),
              ),
              const SizedBox(width: 16),
              
              // Реквізити
              Expanded(
                child: AddEntityButton(
                  label: 'Props',
                  selectedItems: _selectedProps
                      .map((prop) => prop.title)
                      .toList(),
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
            onAddTap: () {
              // TODO: Логіка вибору фото
              setState(() {
                _moodboardImages.add('https://images.unsplash.com/photo-1513694203232-719a280e022f?q=80&w=200&auto=format&fit=crop');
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