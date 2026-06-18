import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:carousel_slider/carousel_slider.dart';

import 'package:flutter_exam/enums/platform.dart';

void goToEmbed(BuildContext context, String platform) {
  context.push('/embed', extra: platform);
}

extension CapitalizeString on String {
  String toFirstUpperCase() {
    if (isEmpty) return this;
    return this[0].toUpperCase() + substring(1);
  }
}

class Other extends StatelessWidget {
  const Other({super.key});

  final List<String> platformList = const ['samsung', 'apple', 'windows'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Others", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.yellow,
        iconTheme: IconThemeData(color: Colors.white),
      ),
      body: Column(
        children: [
          CarouselSlider(
            options: CarouselOptions(
              height: 500,
              autoPlay: true,
              enlargeCenterPage: false,
              autoPlayInterval: const Duration(seconds: 3),
              viewportFraction: 0.8,
            ),

            items: platformList.asMap().entries.map((entry) {
              String value = entry.value;

              return Builder(
                builder: (BuildContext context) {
                  return Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 8.0, // Left and Right padding
                      vertical: 16.0,
                    ),
                    child: Column(
                      children: [
                        Text("You might also like"),
                        const SizedBox(height: 10),
                        Card(
                          color: Colors.white,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(16.0),
                            child: Image.asset(
                              'assets/images/brands/$value.png',
                              fit: BoxFit.contain,
                              width: double.infinity,
                              height: 200,
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          value.toFirstUpperCase(),
                          style: TextStyle(
                            fontSize: 24.0, // Set size in logical pixels
                          ),
                        ),
                        const SizedBox(height: 10),
                        OutlinedButton(
                          style: OutlinedButton.styleFrom(
                            backgroundColor: Colors.yellow,
                            foregroundColor: Colors.white,
                            side: const BorderSide(
                              color: Colors.transparent,
                              width: 0,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(5),
                            ),
                            overlayColor: Colors.transparent,
                          ),
                          onPressed: () => goToEmbed(context, value),
                          child: Text(
                            'Visit ${value.toFirstUpperCase()} Website',
                            style: TextStyle(
                              fontWeight: FontWeight.w900,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
