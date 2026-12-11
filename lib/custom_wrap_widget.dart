import 'package:flutter/material.dart';

class CustomWrapWidget extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Wrap(
        spacing: 10,
        runSpacing: 10,
        children: [
          ...List.generate(10, (index) {
            return Container(
              height: 100,
              width: 100,
              color: Colors.deepPurple,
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
