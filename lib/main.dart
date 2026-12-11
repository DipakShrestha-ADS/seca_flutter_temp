import 'package:flutter/material.dart';
import 'package:seca_flutter_project/day2/widget_fundamental.dart';

void main() {
  runApp(HomePage());
}

class HomePage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: WidgetFundamental(),
    );
  }
}
