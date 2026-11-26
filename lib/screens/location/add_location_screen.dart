import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/widgets/forms/forms_screen_layout.dart';
import '../../core/widgets/inputs/photo_input.dart';
import '../../core/widgets/inputs/def_text_field.dart';
import '../../core/widgets/buttons/cancel_button.dart';
import '../../core/widgets/buttons/save_button.dart';
import '../../core/providers/location_provider.dart';
import '../../core/models/location_model.dart';

class AddLocationScreen extends StatefulWidget {
  const AddLocationScreen({super.key});

  @override
  State<AddLocationScreen> createState() => _AddLocationScreenState();
}

class _AddLocationScreenState extends State<AddLocationScreen> {
  final _nameController = TextEditingController();
  final _addressController = TextEditingController();
  final _notesController = TextEditingController();
  String? _imageUrl;

  @override
  void dispose() {
    _nameController.dispose();
    _addressController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  void _saveLocation() {
    final newLocation = LocationModel(
      title: _nameController.text,
      subtitle: _addressController.text,
      notes: _notesController.text,
      imageUrl: _imageUrl ?? '',
    );

    // Зберігаємо через провайдер
    context.read<LocationProvider>().addLocation(newLocation);
    
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return FormScreenLayout(
      title: 'Add Location',
      activeSidebarIndex: 2,
      
      footer: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          AppCancelButton(
            onPressed: () => Navigator.pop(context),
          ),
          AppSaveButton(
            onPressed: () {
              _saveLocation();
            },
          ),
        ],
      ),

      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          DefLabeledField(
            label: 'Location name',
            hintText: 'Enter location name',
            controller: _nameController,
          ),
          
          // Поле адреси
          DefLabeledField(
            label: 'Address',
            hintText: 'Enter address',
            controller: _addressController,
          ),
          
          // Поле фото
          PhotoUploadField(
            imageUrl: _imageUrl,
            onTap: () {
              setState(() {
                _imageUrl = 'https://images.unsplash.com/photo-1513694203232-719a280e022f';
              });
            },
            onRemove: () {
              setState(() {
                _imageUrl = null;
              });
            },
          ),
          
          // Поле нотаток
          DefLabeledField(
            label: 'Notes',
            hintText: 'Add any notes about this location...',
            controller: _notesController,
            maxLines: 4,
          ),
        ],
      ),
    );
  }
}