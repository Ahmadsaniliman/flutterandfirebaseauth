import 'package:flutter/material.dart';

void modalLoading(BuildContext context, String errorMessage) {
  showDialog(
    context: context,
    barrierDismissible: false,
    barrierColor: Colors.black.withOpacity(0.7),
    builder: (context) => AlertDialog(
      content: SizedBox(
        height: 100,
        child: Text(errorMessage),
      ),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          child: const Text('OK'),
        ),
      ],
    ),
  );
}
