import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_exam/components/logout_dialog.dart';

import 'package:go_router/go_router.dart';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  late Map<String, dynamic> profile;

  late bool isInitializing = true;

  final List<String> platformList = const [
    'youtube',
    'spotify',
    'facebook',
    '',
  ];

  Future<void> getProfile() async {
    final prefs = await SharedPreferences.getInstance();

    String? jsonString = prefs.getString('profile');

    if (jsonString == null) return;

    setState(() {
      profile = jsonDecode(jsonString);
      isInitializing = false;
    });
  }

  @override
  void initState() {
    super.initState();

    getProfile();
  }

  void goToDetail(BuildContext context, String platform) {
    context.push('/detail', extra: platform);
  }

  void goToOther(BuildContext context) {
    context.push('/other');
  }

  @override
  Widget build(BuildContext context) {
    if (isInitializing) {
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
              Center(child: Text('Fetching Data')),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            // 1. The Circular Profile / Logo Picture
            ClipRRect(
              borderRadius: BorderRadius.circular(20), // Makes the image round
              child: InkWell(
                onTap: () => {
                  LogoutDialog.show(
                    context: context,
                    title: "",
                    content: "",
                    confirmText: "Logout",
                    closeText: "Close",
                    onConfirm: () {
                      context.go(
                        '/loading',
                        extra: <String, dynamic>{
                          "username": "",
                          "otp": "",
                          "islogout": true,
                        },
                      );
                    },
                  ),
                },
                child: Image.network(
                  profile['profilePicture'], // Replace with your image URL or asset
                  width: 40,
                  height: 40,
                  fit: BoxFit.cover,
                ),
              ),
            ),

            // 2. Space between the picture and the text
            const SizedBox(width: 12),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  profile['userName'],
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  profile['userId'],
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(64.0),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 32.0,
          mainAxisSpacing: 32.0,
          childAspectRatio: 1,
        ),
        itemCount: platformList.length,
        itemBuilder: (context, index) {
          final image = 'assets/images/brands/${platformList[index]}.png';
          final platform = platformList[index];

          return InkWell(
            hoverColor: Colors.transparent,
            splashColor: Colors.transparent,
            highlightColor: Colors.transparent,
            onTap: () =>
                index == 3 ? goToOther(context) : goToDetail(context, platform),
            child: Card(
              color: index == 3 ? Colors.yellow : null,
              child: Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(5),
                  child: index == 3
                      ? Icon(Icons.login, color: Colors.white, size: 80)
                      : Image.asset(image),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
