import 'package:color_matching/HOME_PAGE/SPLASH_PAGE.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(ColorMixMatchGame());
}

class ColorMixMatchGame extends StatefulWidget {
  @override
  _ColorMixMatchGameState createState() => _ColorMixMatchGameState();
}

class _ColorMixMatchGameState extends State<ColorMixMatchGame> {

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home:splash_page(),
    );
  }

}
