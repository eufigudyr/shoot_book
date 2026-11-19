import 'package:flutter/material.dart';
import '../../core/theme/colors.dart';
import '../../core/widgets/forms/forms_screen_layout.dart';
import '../../core/widgets/inputs/def_text_field.dart';
import '../../core/widgets/buttons/cancel_button.dart';
import '../../core/widgets/buttons/save_button.dart';
import '../../core/widgets/buttons/delete_button.dart';
import '../../core/widgets/buttons/add_entity_button.dart';
import '../../core/widgets/inputs/moodboard_uploader.dart';
import '../../core/widgets/forms/delete_confirm_form.dart';

class EditShootScreen extends StatefulWidget {
  final Map<String, dynamic> shootData;

  const EditShootScreen({super.key, required this.shootData});

  @override
  State<EditShootScreen> createState() => _EditShootScreenState();
}

class _EditShootScreenState extends State<EditShootScreen> {
  late TextEditingController _titleController;
  late TextEditingController _typeController;
  late TextEditingController _timeController;
  late TextEditingController _notesController;
  
  DateTime _selectedDate = DateTime.now();
  late List<String> _moodboardImages;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.shootData['title'] ?? '');
    _typeController = TextEditingController(text: widget.shootData['type'] ?? '');
    _timeController = TextEditingController(text: widget.shootData['time'] ?? '');
    _notesController = TextEditingController(text: widget.shootData['notes'] ?? '');
    
    // список фото
    _moodboardImages = List<String>.from(widget.shootData['moodboardImages'] ?? []);
    
    if (widget.shootData['date'] != null) {
      _selectedDate = widget.shootData['date'];
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _typeController.dispose();
    _timeController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  void _showDeleteDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return DeleteConfirmationDialog(
          title: 'Delete this shoot?',
          description: 'This action cannot be undone. The shoot will be permanently removed from your calendar.',
          itemName: _titleController.text.isEmpty ? 'Unnamed Shoot' : _titleController.text,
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
            onPressed: () {
              // TODO: Збереження змін
              Navigator.pop(context);
            },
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

          // Локація, Учасники, Пропси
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