import 'package:flutter/material.dart';

class CustomTextField extends StatefulWidget {
    const CustomTextField({
    super.key,
    this.initialValue,
    this.labelText,
    this.hintText,
    this.onChanged,
  });

  final String? initialValue;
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
    controller = TextEditingController(text: widget.initialValue);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      maxLength: 12,
      decoration: InputDecoration(
        labelText: widget.labelText,
        border: const OutlineInputBorder(borderRadius: BorderRadius.zero),
        hintText: widget.hintText,
        suffix: const Opacity(
          opacity: 0.4,
          child: Icon(Icons.person),
        ),
      ),
      onChanged: widget.onChanged,
    );
  }
}