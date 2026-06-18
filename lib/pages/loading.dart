import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'dart:convert';
import 'package:http/http.dart' as http;

class Loading extends StatefulWidget {
  final String username;
  final String otp;
  final bool islogout;
  const Loading({
    super.key,
    required this.username,
    required this.otp,
    required this.islogout,
  });

  @override
  State<Loading> createState() => LoadingState();
}

class LoadingState extends State<Loading> {
  String text = "Logging In";

  @override
  void initState() {
    super.initState();

    if (!widget.islogout) {
      goToLogin(context);
    } else {
      goToLogout(context);
    }
  }

  Future<void> saveProfile(Map<String, dynamic> profile) async {
    final prefs = await SharedPreferences.getInstance();
    String json = jsonEncode(profile);
    await prefs.setString('profile', json);
  }

  Future<void> saveSocials(List<dynamic> socials) async {
    final prefs = await SharedPreferences.getInstance();
    String json = jsonEncode(socials);
    await prefs.setString('socials', json);
  }

  Future<void> getSocials(BuildContext context) async {
    setState(() {
      text = "Fetching Data";
    });

    final url = Uri.parse('https://indexcodex.com/api/v1/socials'.trim());

    try {
      final response = await http.get(
        url,
        headers: {'CLIENT_ID': 'rgbexam', 'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        final List<dynamic> socials = jsonDecode(response.body);
        saveSocials(socials);

        context.go('/');
      }
    } catch (e) {
      print(e);
    }
  }

  Future<void> goToLogin(BuildContext context) async {
    final url = Uri.parse('https://indexcodex.com/api/v1/login'.trim());

    try {
      final response = await http.post(
        url,
        headers: {'CLIENT_ID': 'rgbexam', 'Content-Type': 'application/json'},
        body: jsonEncode({'userName': widget.username, 'otp': widget.otp}),
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);

        String status = data['loginStatus'];

        if (status == 'success') {
          getSocials(context);
          saveProfile(data);
        }
      } else {
        if (!context.mounted) return;

        context.go('/login', extra: true);
      }
    } catch (e) {
      if (!context.mounted) return;

      context.go('/login', extra: true);
    }
  }

  void goToLogout(BuildContext context) {
    setState(() {
      text = "Logging out";
    });

    if (!context.mounted) return;

    Timer(const Duration(seconds: 3), () {
      context.go('/login', extra: false);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Center(
              child: LoadingAnimationWidget.staggeredDotsWave(
                color: Colors.grey.shade500,
                size: 80,
              ),
            ),
            Center(child: Text(text)),
          ],
        ),
      ),
    );
  }
}
