import 'package:flutter/material.dart';

class CustomTextField extends StatefulWidget {
  const CustomTextField({
    super.key,
    this.value,
    this.labelText,
    this.hintText,
    this.onChanged,
  });

  final String? value;
  final String? labelText;
  final String? hintText;
  final Function(String value)? onChanged;

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  late final TextEditingController controller;

  @override
  void initState() {
    controller = TextEditingController(text: widget.value);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    controller.value = TextEditingValue(text: widget.value ?? '');
    return TextField(
      style: const TextStyle(fontSize: 14),
      key: widget.key,
      controller: controller,
      maxLength: 12,
      decoration: InputDecoration(
        counterText: '',
        hintText: widget.hintText,
        hintFadeDuration: Duration(seconds: 1),
        hintStyle: TextStyle(
          fontSize: 14,
          color: Theme.of(
            context,
          ).textTheme.bodyMedium?.color?.withValues(alpha: 0.5),
        ),
      ),
      onChanged: widget.onChanged,
      onTapOutside: (_) => FocusScope.of(context).requestFocus(FocusNode()),
    );
  }
}
