import 'package:flutter/material.dart';

enum Platform {
  youtube(title: 'YouTube', url: 'https://youtube.com', color: Colors.red),
  facebook(title: 'Facebook', url: 'https://facebook.com', color: Colors.blue),
  spotify(title: 'Spotify', url: 'https://spotify.com', color: Colors.green),
  apple(title: 'Apple', url: 'https://apple.com', color: Colors.yellow),
  windows(title: 'Windows', url: 'https://microsoft.com', color: Colors.yellow),
  samsung(title: 'Samsung', url: 'https://samsung.com', color: Colors.yellow);

  final String title;
  final Color color;
  final String url;

  const Platform({required this.title, required this.color, required this.url});

  static Platform getData(String key) {
    return Platform.values.byName(key);
  }
}
