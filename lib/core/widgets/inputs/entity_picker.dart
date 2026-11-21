
import 'package:flutter/material.dart';
import '../../theme/colors.dart';

class EntityPickerDialog<T> extends StatefulWidget {
  final String title;
  final List<T> items;
  final List<T> initialSelected;
  final String Function(T) titleBuilder;
  final String Function(T)? subtitleBuilder;
  final bool multiSelect;

  const EntityPickerDialog({
    super.key,
    required this.title,
    required this.items,
    required this.titleBuilder,
    this.subtitleBuilder,
    this.initialSelected = const [],
    this.multiSelect = true,
  });

  @override
  State<EntityPickerDialog<T>> createState() =>
      _EntityPickerDialogState<T>();
}

class _EntityPickerDialogState<T>
    extends State<EntityPickerDialog<T>> {

  late List<T> _selectedItems;

  @override
  void initState() {
    super.initState();
    _selectedItems = List.from(widget.initialSelected);
  }

  // Перевірка чи сутність уже вибрана
  bool _isSelected(T item) {
    return _selectedItems.any((selected) {
      return widget.titleBuilder(selected) ==
          widget.titleBuilder(item);
    });
  }

  void _toggleItem(T item) {
    setState(() {
      if (_isSelected(item)) {
        _selectedItems.removeWhere((selected) {
          return widget.titleBuilder(selected) ==
              widget.titleBuilder(item);
        });
      } else {
        if (!widget.multiSelect) {
          _selectedItems.clear();
        }

        _selectedItems.add(item);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: AppColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Container(
        width: 450,
        constraints: const BoxConstraints(
          maxHeight: 550,
        ),
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Заголовок
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  widget.title,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    color: AppColors.textHeading,
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close),
                ),
              ],
            ),


            const SizedBox(height: 16),

            // Список сутностей
            Flexible(
              child: widget.items.isEmpty
                  ? const Center(
                      child: Padding(
                        padding: EdgeInsets.all(24),
                        child: Text('No entities found'),
                      ),
                    )
                  : ListView.builder(
                      shrinkWrap: true,
                      itemCount: widget.items.length,
                      itemBuilder: (context, index) {
                        final item = widget.items[index];
                        final isSelected = _isSelected(item);

                        return CheckboxListTile(
                          value: isSelected,
                          activeColor: AppColors.primary,
                          title: Text(
                            widget.titleBuilder(item),
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                              color: AppColors.textHeading,
                            ),
                          ),
                          subtitle: widget.subtitleBuilder != null
                              ? Text(widget.subtitleBuilder!(item))
                              : null,
                          controlAffinity:
                              ListTileControlAffinity.trailing,
                          onChanged: (_) => _toggleItem(item),
                        );
                      },
                    ),
            ),

            const SizedBox(height: 20),

            // Кнопки
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                OutlinedButton(
                  onPressed: () => Navigator.pop(context),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.textMain,
                    side: const BorderSide(
                      color: AppColors.borderUnfocused,
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 20,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text('Cancel'),
                ),
                const SizedBox(width: 16),
                
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 20,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onPressed: () {
                    Navigator.pop(context, _selectedItems);
                  },
                  child: const Text('Add selected'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
