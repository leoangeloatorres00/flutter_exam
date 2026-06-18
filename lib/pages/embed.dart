import 'package:flutter/material.dart';
import 'package:flutter_exam/enums/platform.dart';

import 'package:webview_flutter/webview_flutter.dart';

class Embed extends StatefulWidget {
  final String platform;
  const Embed({super.key, required this.platform});

  @override
  State<Embed> createState() => EmbedState();
}

class EmbedState extends State<Embed> {
  late final WebViewController _controller;
  late final Platform targetPlatform;

  @override
  void initState() {
    super.initState();

    targetPlatform = Platform.getData(widget.platform);

    final String url = targetPlatform.url;

    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..loadRequest(Uri.parse(url));
  }

  @override
  Widget build(BuildContext context) {
    final String title = targetPlatform.title;
    final Color color = targetPlatform.color;

    return Scaffold(
      appBar: AppBar(
        title: Text(title, style: TextStyle(color: Colors.white)),
        backgroundColor: color,
        iconTheme: IconThemeData(color: Colors.white),
      ),
      body: WebViewWidget(controller: _controller),
    );
  }
}
