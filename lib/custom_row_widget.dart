import 'package:flutter/material.dart';

class CustomRowWidget extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        spacing: 20,
        children: [
          ...List.generate(50, (index) {
            return Container(
              height: 100,
              width: 100,
              color: Colors.green,
              // margin: EdgeInsets.all(8),
              child: Center(
                child: Text("Index: $index"),
              ),
            );
          }),
        ],
      ),
    );
  }
}
