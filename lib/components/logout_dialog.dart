import 'package:flutter/material.dart';

class LogoutDialog extends StatelessWidget {
  final String title;
  final String content;
  final String confirmText;
  final String closeText;
  final VoidCallback onConfirm;

  const LogoutDialog({
    super.key,
    required this.title,
    required this.content,
    this.confirmText = 'Confirm',
    this.closeText = 'Close',
    required this.onConfirm,
  });

  // Reusable static function to handle the native showDialog pipeline easily
  static Future<void> show({
    required BuildContext context,
    required String title,
    required String content,
    String confirmText = 'Confirm',
    String closeText = 'Close',
    required VoidCallback onConfirm,
  }) {
    return showDialog<void>(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext context) {
        return LogoutDialog(
          title: title,
          content: content,
          confirmText: confirmText,
          closeText: closeText,
          onConfirm: onConfirm,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
      actionsPadding: const EdgeInsets.symmetric(
        horizontal: 16.0,
        vertical: 16.0,
      ),
      actions: [
        Column(
          children: [
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () {
                  Navigator.of(context).pop(); // Close dialog frame first
                  onConfirm(); // Execute the separate trigger callback
                },
                style: OutlinedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5),
                  ),
                  overlayColor: Colors.transparent,
                  foregroundColor: Colors.red,
                ),
                child: Text(confirmText),
              ),
            ),
            SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () => Navigator.of(context).pop(),
                style: OutlinedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5),
                  ),
                  overlayColor: Colors.transparent,
                  foregroundColor: Colors.blue,
                ),
                child: Text(closeText),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
