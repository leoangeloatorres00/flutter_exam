import 'package:flutter/material.dart';
import 'package:flutter_exam/enums/platform_details.dart';

import 'package:go_router/go_router.dart';

import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class Details extends StatefulWidget {
  final String platform;
  const Details({super.key, required this.platform});

  @override
  State<Details> createState() => DetailsState();
}

class DetailsState extends State<Details> {
  late final PlatformDetails targetPlatform;
  late final dynamic socialData;
  late List<dynamic> socials;

  void goToEmbed(BuildContext context, String platform) {
    context.push('/embed', extra: platform);
  }

  @override
  void initState() {
    super.initState();

    getSocials();
    targetPlatform = PlatformDetails.getData(widget.platform);
  }

  dynamic getFilteredSocials() {
    final List<dynamic> filteredSocials = socials.where((item) {
      if (item['name'] == null) return false;

      return item['name'].toString().toLowerCase().contains(
        widget.platform.toLowerCase(),
      );
    }).toList();

    return filteredSocials.first;
  }

  Future<void> getSocials() async {
    final prefs = await SharedPreferences.getInstance();

    String? jsonString = prefs.getString('socials');

    if (jsonString == null) return;

    setState(() {
      socials = jsonDecode(jsonString);
    });

    socialData = getFilteredSocials();
  }

  @override
  Widget build(BuildContext context) {
    final String title = socialData['name'];
    final Color color = targetPlatform.color;
    final String image = socialData['imgUrl'];
    final String description = socialData['history'];

    return Scaffold(
      appBar: AppBar(
        title: Text(title, style: TextStyle(color: Colors.white)),
        iconTheme: IconThemeData(color: Colors.white),
        backgroundColor: color,
      ),
      body: Column(
        children: [
          Image.network(image),
          Padding(
            padding: EdgeInsets.all(32),
            child: Text(description, maxLines: 6),
          ),
          OutlinedButton(
            style: OutlinedButton.styleFrom(
              backgroundColor: color,
              foregroundColor: Colors.white,
              side: const BorderSide(color: Colors.transparent, width: 0),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(5),
              ),
              overlayColor: Colors.transparent,
            ),
            onPressed: () => goToEmbed(context, widget.platform),
            child: Text(
              'Visit $title',
              style: TextStyle(
                fontWeight: FontWeight.w900,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
