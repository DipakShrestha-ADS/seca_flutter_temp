import 'package:flutter/material.dart';

class CustomListviewBuilder extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: 1000,
      itemBuilder: (ctx, i) {
        return Container(
          height: 150,
          width: 150,
          color: Colors.black,
          child: Center(
            child: Text(
              "In: $i",
              style: TextStyle(color: Colors.red),
            ),
          ),
        );
      },
      separatorBuilder: (ctx, index) {
        return SizedBox(
          height: 20,
          child: Text("this is seperator"),
        );
      },
    );
  }
}
