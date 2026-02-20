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
      key: widget.key,
      controller: controller,
      maxLength: 12,
      decoration: InputDecoration(
        labelText: widget.labelText,
        border: const OutlineInputBorder(borderRadius: BorderRadius.zero),
        hintText: widget.hintText,
        suffix: Opacity(
          opacity: 0.7,
          child: IconButton(
            onPressed: () {
              controller.clear();
              if (widget.onChanged != null) {
                widget.onChanged!('');
              }
            },
            icon: Text('X'),
          ),
        ),
      ),
      onChanged: widget.onChanged,
    );
  }
}
