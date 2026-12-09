import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/widgets/forms/forms_screen_layout.dart';
import '../../core/widgets/inputs/photo_input.dart';
import '../../core/widgets/inputs/quantity_input.dart';
import '../../core/widgets/inputs/def_text_field.dart';
import '../../core/widgets/buttons/cancel_button.dart';
import '../../core/widgets/buttons/save_button.dart';
import '../../core/providers/prop_provider.dart';
import '../../core/models/prop_model.dart';

class AddPropScreen extends StatefulWidget {
  const AddPropScreen({super.key});

  @override
  State<AddPropScreen> createState() => _AddPropScreenState();
}

class _AddPropScreenState extends State<AddPropScreen> {
  final _nameController = TextEditingController();
  final _notesController = TextEditingController();
  int _quantity = 1;
  String? _imageUrl;

  @override
  void dispose() {
    _nameController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _saveProp() async {
    final newProp = PropModel(
      title: _nameController.text,
      description: _notesController.text,
      quantity: _quantity,
      imageUrl: _imageUrl ?? '',
    );

    try {
      await context.read<PropProvider>().addProp(newProp);
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Could not save prop: $error')));
      return;
    }
    if (!mounted) return;
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return FormScreenLayout(
      title: 'Add Prop',
      activeSidebarIndex: 1,

      footer: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          AppCancelButton(onPressed: () => Navigator.pop(context)),
          AppSaveButton(onPressed: _saveProp),
        ],
      ),

      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DefLabeledField(
            label: 'Prop Name',
            hintText: 'Enter prop name',
            controller: _nameController,
          ),
          QuantityInput(
            quantity: _quantity,
            onChanged: (val) => setState(() => _quantity = val),
          ),
          PhotoUploadField(
            imageUrl: _imageUrl,
            folder: 'props',
            onImageUploaded: (imageUrl) => setState(() => _imageUrl = imageUrl),
            onRemove: () {
              setState(() {
                _imageUrl = null;
              });
            },
          ),
          DefLabeledField(
            label: 'Notes',
            hintText: 'Add any notes about this prop...',
            controller: _notesController,
            maxLines: 4,
          ),
        ],
      ),
    );
  }
}
