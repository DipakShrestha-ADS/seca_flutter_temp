import 'package:flutter/material.dart';

class CustomGridviewBuilder extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      gridDelegate:
          SliverGridDelegateWithMaxCrossAxisExtent(
            maxCrossAxisExtent: 200,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
          ),
      padding: EdgeInsets.only(
        bottom: 100,
        left: 10,
        right: 10,
      ),
      itemCount: 200,
      itemBuilder: (ctx, i) {
        return Container(
          color: Colors.lightBlue,
          child: Center(
            child: Text("Index: $i"),
          ),
        );
      },
    );
  }
}
