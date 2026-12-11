import 'package:flutter/material.dart';

class CustomColumnWidget extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ...List.generate(50, (index) {
          return Container(
            height: 100,
            width: 100,
            color: Colors.deepPurple,
            margin: EdgeInsets.all(8),
            child: Center(
              child: Text("Index: $index"),
            ),
          );
        }),
      ],
    );
  }
}
