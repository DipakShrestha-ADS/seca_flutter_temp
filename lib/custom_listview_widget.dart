import 'package:flutter/material.dart';

class CustomListviewWidget extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      scrollDirection: Axis.horizontal,
      reverse: true,
      children: List.generate(100, (index) {
        return Container(
          height: 150,
          width: 100,
          color: Colors.brown,
          child: Center(
            child: Text("I : $index"),
          ),
        );
      }),
    );
  }
}
