import 'package:flutter/material.dart';

class MyTextField extends StatelessWidget {
  const MyTextField({
    super.key,
    required this.controller,
    required this.label,
    this.obscureText = false,
    this.validator,
  });
  final TextEditingController controller;
  final String label;
  final bool obscureText;
  final Function(String? value)? validator;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 2),
          child: Text(
            label,
            style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
          ),
        ),
        TextFormField(
          textCapitalization: TextCapitalization.sentences,
          validator: (value) => validator!(value),
          controller: controller,
          obscureText: obscureText,
          decoration: InputDecoration(
            filled: true,
            isDense: true,
            // enabledBorder: OutlineInputBorder(
            //   borderSide: BorderSide(
            //     // color: Theme.of(context).colorScheme.primary,
            //     width: 2,
            //   ),
            //   borderRadius: BorderRadius.circular(6),
            // ),
            border: OutlineInputBorder(
              borderSide: BorderSide.none,
              borderRadius: BorderRadius.circular(6),
            ),
          ),
          keyboardType: TextInputType.emailAddress,
        ),
      ],
    );
  }
}
