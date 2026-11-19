import 'package:flutter/material.dart';
import '../../core/theme/colors.dart';
import '../../core/widgets/forms/forms_screen_layout.dart';
import '../../core/widgets/inputs/def_text_field.dart';
import '../../core/widgets/buttons/cancel_button.dart';
import '../../core/widgets/buttons/save_button.dart';
import '../../core/widgets/buttons/add_entity_button.dart';
import '../../core/widgets/inputs/moodboard_uploader.dart';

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
  
  final DateTime _selectedDate = DateTime.now();
  final List<String> _moodboardImages = []; 

  @override
  void dispose() {
    _titleController.dispose();
    _typeController.dispose();
    _timeController.dispose();
    _notesController.dispose();
    super.dispose();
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
            onPressed: () {},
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
                child: DefLabeledField(
                  label: 'Date',
                  hintText: 'Select date',
                  controller: TextEditingController(text: '${_selectedDate.day}-${_selectedDate.month}-${_selectedDate.year}'),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: DefLabeledField(
                  label: 'Time Frame',
                  hintText: 'e.g. 10:00 AM - 02:00 PM',
                  controller: _timeController,
                ),
              ),
            ],
          ),

          // Локація, Учасники, Реквізит
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Локація 
              Expanded(
                child: AddEntityButton(
                  label: 'Location',
                  onTap: () {
                    // TODO: Вибір локації
                  },
                ),
              ),
              const SizedBox(width: 16),
              
              // Учасники
              Expanded(
                child: AddEntityButton(
                  label: 'Participants',
                  onTap: () {
                    // TODO: Додавання учасників
                  },
                ),
              ),
              const SizedBox(width: 16),
              
              // Реквізити
              Expanded(
                child: AddEntityButton(
                  label: 'Props',
                  onTap: () {
                    // TODO: Додавання реквізитів
                  },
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