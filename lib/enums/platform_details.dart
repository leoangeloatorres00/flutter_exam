import 'package:flutter/material.dart';

enum PlatformDetails {
  youtube(
    title: 'YouTube',
    description:
        "YouTube is an American online video-sharing platform headquarted in San Bruno, California, founded by three former PayPal employees - Chad Hurley, Steve Chen, and Jawed Karim - in February 2005. Google bought the site in November 2006 for US\$1.65 billion, since which it operates as one of Google's subsidiaries",
    image: 'assets/images/offices/youtube.jpg',
    color: Colors.red,
  ),
  facebook(
    title: 'Facebook',
    description:
        "Facebook is a social media and social networking service owned by the American technology conglomerate Meta, Its name derives from facebook directories often given to American university students.",
    image: 'assets/images/offices/facebook.jpg',
    color: Colors.blue,
  ),
  spotify(
    title: 'Spotify',
    description:
        "Spotify offers digital copyright restricted recorded audio content, including more than 100 million songs and six million podcast titles, from record labels and media companies. Users can search for music based on artist, album, or genre, and can create, edit, and share playlists.",
    image: 'assets/images/offices/spotify.jpg',
    color: Colors.green,
  );

  final Color color;
  final String image;
  final String title;
  final String description;

  const PlatformDetails({
    required this.color,
    required this.image,
    required this.title,
    required this.description,
  });

  static PlatformDetails getData(String key) {
    return PlatformDetails.values.byName(key);
  }
}
