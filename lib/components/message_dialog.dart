import 'package:flutter/material.dart';

class MessageDialog extends StatelessWidget {
  final String title;
  final String content;
  final String buttonText;

  const MessageDialog({
    super.key,
    required this.title,
    required this.content,
    required this.buttonText,
  });

  // Reusable static function to handle the native showDialog pipeline easily
  static Future<void> show({
    required BuildContext context,
    required String title,
    required String content,
    required String buttonText,
  }) {
    return showDialog<void>(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext context) {
        return MessageDialog(
          title: title,
          content: content,
          buttonText: buttonText,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
      title: Center(child: Text(title)),
      content: Padding(
        padding: EdgeInsets.only(top: 16, bottom: 16),
        child: Text(content, textAlign: TextAlign.center),
      ),
      actionsPadding: EdgeInsets.zero,
      contentPadding: EdgeInsets.zero,
      actions: [
        const Divider(),
        Center(
          child: TextButton(
            onPressed: () => Navigator.of(context).pop(), // Close the dialog
            style: TextButton.styleFrom(
              overlayColor: Colors.transparent,
              padding: EdgeInsets.only(top: 16, bottom: 24),
            ),
            child: Text(buttonText),
          ),
        ),
      ],
    );
  }
}
