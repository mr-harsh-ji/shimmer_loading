import 'package:flutter/cupertino.dart';

class NextScreen extends StatelessWidget {
  const NextScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Hero(tag: "moon", child: Image.network("https://pngfre.com/wp-content/uploads/moon-52.png"));
  }
}
