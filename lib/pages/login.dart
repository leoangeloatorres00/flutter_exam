import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_exam/components/otp_dialog.dart';
import 'package:flutter_exam/components/message_dialog.dart';

import 'package:go_router/go_router.dart';

class Login extends StatefulWidget {
  final bool showDialogError;
  const Login({super.key, this.showDialogError = false});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  late final TextEditingController _textController;

  late bool isDialogError;
  String errorMessage = "";
  bool isActive = false;
  bool isError = false;
  bool showOTP = false;

  String _myBoundVariable = '';

  @override
  void initState() {
    super.initState();

    isDialogError = widget.showDialogError;

    _textController = TextEditingController(text: _myBoundVariable);

    // 4. Listen to changes to sync the field with your variable
    _textController.addListener(() {
      setState(() {
        _myBoundVariable = _textController.text;
      });
    });
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  void showOTPDialog(BuildContext context) {
    setState(() {
      showOTP = true;
    });
  }

  void goToLogin(BuildContext context, String verificationCode) {
    context.go(
      '/loading',
      extra: <String, dynamic>{
        "username": _textController.text,
        "otp": verificationCode,
        "islogout": false,
      },
    );
  }

  void onInputChecked(String input) {
    final alphanumericRegExp = RegExp(r'^[a-zA-Z0-9]+$');

    bool isEmpty = input.isNotEmpty;
    bool isExceed = input.length > 24;
    bool isInputValid = !alphanumericRegExp.hasMatch(input);

    setState(() {
      isActive = (isEmpty && !isExceed && !isInputValid);
    });

    setState(() {
      isError = (!isEmpty || isExceed || isInputValid);
    });

    setState(() {
      if (!isEmpty) {
        errorMessage = 'please enter your username';
      } else if (isExceed) {
        errorMessage = 'Must not exceed 24 characters';
      } else if (isInputValid) {
        errorMessage = 'Value must be a alphanumeric';
      } else {
        errorMessage = '';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    if (mounted) {
      if (isDialogError) {
        Timer(const Duration(seconds: 0), () {
          MessageDialog.show(
            context: context,
            title: "Error",
            content: "Login Failed. try again",
            buttonText: "Close",
          );
        });

        setState(() {
          isDialogError = false; // Works perfectly!
        });
      }

      if (showOTP) {
        Timer(const Duration(seconds: 0), () {
          OTPDialog.show(
            context: context,
            title: "Verify It's You",
            confirmText: "Enter",
            closeText: 'Close',
            onConfirm: (verificationCode) {
              goToLogin(context, verificationCode);
            },
            onClose: () {
              setState(() {
                showOTP = false;
              });
            },
          );
        });
      }
    }

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              height: 250,
              width: 300, // Fills horizontal space
              child: Stack(
                children: [
                  // 1. YouTube Card (Back Layer - Top Left)
                  Positioned(
                    top: 20,
                    left: 20,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(5),
                      child: Image.asset(
                        'assets/images/brands/youtube.png',
                        width: 120,
                        height: 120,
                      ),
                    ),
                  ),

                  // 2. Spotify Card (Middle Layer - Centered)
                  Positioned(
                    top: 50,
                    left: 90, // 👈 Slightly overlaps the YouTube card
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(5),
                      child: Image.asset(
                        'assets/images/brands/spotify.png',
                        width: 120,
                        height: 120,
                      ),
                    ),
                  ),

                  // 3. Facebook Card (Front Layer - Bottom Right)
                  Positioned(
                    top: 80,
                    left: 160, // 👈 Overlaps the Spotify card
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(5),
                      child: Image.asset(
                        'assets/images/brands/facebook.png',
                        width: 120,
                        height: 120,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              width: 300,
              child: TextField(
                controller: _textController,
                decoration: InputDecoration(
                  hintText: 'Username',
                  hintStyle: TextStyle(color: Colors.grey.shade400),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(5),
                    borderSide: BorderSide(
                      color: isError
                          ? Colors.red
                          : isActive
                          ? Colors.blue
                          : Colors.grey.shade300,
                      width: 1.5,
                    ),
                  ),

                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(5),
                    borderSide: BorderSide(
                      color: isError
                          ? Colors.red
                          : isActive
                          ? Colors.blue
                          : Colors.grey.shade300,
                      width: 1.5,
                    ),
                  ),
                ),
                onChanged: (newValue) => onInputChecked(newValue),
              ),
            ),

            Padding(
              padding: EdgeInsets.symmetric(vertical: (isError ? 5 : 0)),
              child: Text(
                errorMessage,
                style: TextStyle(
                  fontWeight: FontWeight.w900,
                  color: Colors.red,
                ),
              ),
            ),

            SizedBox(
              width: 300,
              height: 45,
              child: OutlinedButton(
                onPressed: isActive ? () => showOTPDialog(context) : null,
                style: OutlinedButton.styleFrom(
                  backgroundColor: isActive
                      ? Colors.green
                      : isActive
                      ? Colors.blue
                      : Colors.grey.shade300,
                  foregroundColor: isActive ? Colors.white : Colors.black54,
                  side: const BorderSide(color: Colors.transparent, width: 0),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5),
                  ),
                  overlayColor: Colors.transparent,
                ),
                child: const Text(
                  'Enter',
                  style: TextStyle(fontWeight: FontWeight.w900),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
