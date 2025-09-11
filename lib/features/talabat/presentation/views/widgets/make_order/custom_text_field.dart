import 'package:flutter/material.dart';
import 'package:tagxiuser/styles/styles.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField({
    super.key,
    required this.hintTitle,
    required this.controller,
    this.textInputType,
    this.numberOfLines = 1,
    this.notRequired = false,
  });
  final TextInputType? textInputType;
  final String hintTitle;
  final TextEditingController controller;
  final int numberOfLines;
  final bool notRequired;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          hintTitle,
          style: TextStyle(fontSize: sixteen * scrwidth),
        ),
        TextFormField(
          validator: (value) {
            if ((value == null || value == "") && !notRequired) {
              return "$hintTitle مطلوب";
            } else {
              return null;
            }
          },
          keyboardType: textInputType,
          controller: controller,
          decoration: InputDecoration(
            hintText: (hintTitle),
            hintStyle: TextStyle(color: offline),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: offline),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: buttonColor),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: buttonColor),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: buttonColor),
            ),
          ),
          cursorColor: buttonColor,
          minLines: numberOfLines,
          maxLines: null,
        ),
      ],
    );
  }
}
