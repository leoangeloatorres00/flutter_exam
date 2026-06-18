import 'package:flutter/material.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';

class OTPDialog extends StatelessWidget {
  final String title;
  final String confirmText;
  final String closeText;
  final Function(String verificationCode) onConfirm;
  final VoidCallback onClose;

  OTPDialog({
    super.key,
    required this.title,
    this.confirmText = 'Confirm',
    this.closeText = 'Close',
    required this.onConfirm,
    required this.onClose,
  });

  // Reusable static function to handle the native showDialog pipeline easily
  static Future<void> show({
    required BuildContext context,
    required String title,
    String confirmText = 'Confirm',
    String closeText = 'Close',
    required Function(String verificationCode) onConfirm,
    required VoidCallback onClose,
  }) {
    return showDialog<void>(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext context) {
        return OTPDialog(
          title: title,
          confirmText: confirmText,
          closeText: closeText,
          onConfirm: onConfirm,
          onClose: onClose,
        );
      },
    );
  }

  final List<TextEditingController?> _otpFieldsControllers = [];

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 8.0),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
      title: Center(child: Text(title)),
      content: SizedBox(
        width: 600,
        child: Column(
          mainAxisSize:
              MainAxisSize.min, // 👈 CRITICAL: Keeps the dialog height tight
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 0, bottom: 24),
              child: Text('Please verify your 6 digit PIN'),
            ),
            OtpTextField(
              numberOfFields: 6,
              enabledBorderColor: Colors.black54,
              borderColor: Colors.black54,
              showFieldAsBox: true,
              obscureText: false,
              margin: const EdgeInsets.symmetric(horizontal: 2.0),
              handleControllers: (List<TextEditingController?> controllers) {
                _otpFieldsControllers.clear();
                _otpFieldsControllers.addAll(controllers);
              },
              textStyle: const TextStyle(fontSize: 12, color: Colors.black),
              fieldWidth: 50,
            ),
          ],
        ),
      ),
      actionsPadding: EdgeInsets.zero,
      actions: [
        const Divider(),
        Row(
          mainAxisAlignment:
              MainAxisAlignment.spaceEvenly, // Pushes buttons to the right
          children: [
            SizedBox(
              child: TextButton(
                style: TextButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5),
                  ),
                  padding: EdgeInsets.only(top: 16, bottom: 24),
                  overlayColor: Colors.transparent,
                  foregroundColor: Colors.green,
                ),
                onPressed: () {
                  String totalOtp = _otpFieldsControllers
                      .map((controller) => controller?.text ?? "")
                      .join("");

                  if (totalOtp.length == 6) {
                    onConfirm(totalOtp);

                    Navigator.of(context).pop();
                  }
                },
                child: Text(confirmText, style: TextStyle(color: Colors.green)),
              ),
            ),
            const SizedBox(width: 8), // Adds a tiny space between buttons
            SizedBox(
              child: TextButton(
                style: TextButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5),
                  ),
                  padding: EdgeInsets.only(top: 16, bottom: 24),
                  overlayColor: Colors.transparent,
                  foregroundColor: Colors.red,
                ),
                onPressed: () {
                  onClose();
                  Navigator.of(context).pop();
                },
                child: Text(closeText),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
