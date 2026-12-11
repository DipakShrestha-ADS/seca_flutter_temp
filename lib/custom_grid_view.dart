import 'package:flutter/material.dart';

class CustomGridView extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView(
      // gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
      //   crossAxisCount: 4,
      //   mainAxisSpacing: 10,
      //   crossAxisSpacing: 8,
      //   childAspectRatio: 2,
      // ),
      gridDelegate:
          SliverGridDelegateWithMaxCrossAxisExtent(
            maxCrossAxisExtent: 150,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            mainAxisExtent:
                100, //maintain main axis size of the child
          ),
      scrollDirection: Axis.horizontal,
      children: List.generate(100, (index) {
        return Container(
          color: Colors.deepPurple,
          child: Center(
            child: Text(
              "Index: $index",
              style: TextStyle(color: Colors.white),
            ),
          ),
        );
      }),
    );
  }
}
