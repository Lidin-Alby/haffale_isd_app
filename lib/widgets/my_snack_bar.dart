import 'package:flutter/material.dart';

SnackBar mySnackBar(
  BuildContext context, {
  required String message,
  required bool isError,
}) {
  return SnackBar(
    content: Text(message, style: TextStyle(color: Colors.white)),
    backgroundColor:
        isError ? Theme.of(context).colorScheme.error : Colors.green,
    behavior: SnackBarBehavior.floating,
  );
}
