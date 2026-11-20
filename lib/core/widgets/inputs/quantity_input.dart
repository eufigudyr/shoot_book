import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/theme/colors.dart';

class QuantityInput extends StatefulWidget {
  final int quantity;
  final ValueChanged<int> onChanged;

  const QuantityInput({
    super.key,
    required this.quantity,
    required this.onChanged,
  });

  @override
  State<QuantityInput> createState() => _QuantityInputState();
}

class _QuantityInputState extends State<QuantityInput> {
  late final TextEditingController _controller;
  late final FocusNode _focusNode;

  int get _quantity => _boundedQuantity(widget.quantity);

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: _quantity.toString());
    _focusNode = FocusNode()..addListener(_handleFocusChange);
  }

  @override
  void didUpdateWidget(covariant QuantityInput oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!_focusNode.hasFocus && oldWidget.quantity != widget.quantity) {
      _setControllerText(_quantity.toString());
    }
  }

  @override
  void dispose() {
    _focusNode
      ..removeListener(_handleFocusChange)
      ..dispose();
    _controller.dispose();
    super.dispose();
  }

  static int _boundedQuantity(int value) {
    if (value < 1) return 1;
    if (value > 999) return 999;
    return value;
  }

  void _handleFocusChange() {
    if (!_focusNode.hasFocus) {
      _normalizeInput();
    }
  }

  void _normalizeInput() {
    final parsed = int.tryParse(_controller.text) ?? 1;
    final normalized = _boundedQuantity(parsed);
    _setControllerText(normalized.toString());
    if (normalized != widget.quantity) {
      widget.onChanged(normalized);
    }
  }

  void _setControllerText(String value) {
    _controller.value = TextEditingValue(
      text: value,
      selection: TextSelection.collapsed(offset: value.length),
    );
  }

  void _changeQuantity(int value) {
    final bounded = _boundedQuantity(value);
    _setControllerText(bounded.toString());
    if (bounded != widget.quantity) {
      widget.onChanged(bounded);
    }
  }

  void _handleTextChanged(String value) {
    final parsed = int.tryParse(value);
    if (parsed == null) return;

    final bounded = _boundedQuantity(parsed);
    if (bounded != parsed) {
      _setControllerText(bounded.toString());
    }
    if (bounded != widget.quantity) {
      widget.onChanged(bounded);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Quantity',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: AppColors.textMain,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            _buildCircleButton(
              Icons.remove,
              () => _changeQuantity(_quantity - 1),
            ),
            const SizedBox(width: 16),
            SizedBox(
              width: 60,
              height: 40,
              child: TextField(
                controller: _controller,
                focusNode: _focusNode,
                keyboardType: TextInputType.number,
                textInputAction: TextInputAction.done,
                textAlign: TextAlign.center,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(3),
                ],
                onChanged: _handleTextChanged,
                onSubmitted: (_) => _normalizeInput(),
                onTapOutside: (_) => _focusNode.unfocus(),
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textHeading,
                ),
                decoration: InputDecoration(
                  isDense: true,
                  contentPadding: EdgeInsets.symmetric(horizontal: 0, vertical: 12),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(
                      color: AppColors.borderUnfocused,
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(
                      color: AppColors.borderUnfocused,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(
                      color: AppColors.primary,
                      width: 2,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 16),
            _buildCircleButton(Icons.add, () => _changeQuantity(_quantity + 1)),
          ],
        ),
        const SizedBox(height: 20),
      ],
    );
  }

  Widget _buildCircleButton(IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(24),
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.primary, width: 2),
        ),
        child: Icon(icon, size: 20, color: AppColors.primary),
      ),
    );
  }
}
