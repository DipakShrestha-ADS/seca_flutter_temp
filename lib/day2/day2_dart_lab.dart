import 'package:flutter/material.dart';
import 'package:seca_flutter_project/widgets/custom_list_tile.dart';

class Day2DartLab extends StatelessWidget {
  new({super.key});

  var titleStyle = TextStyle(
    color: Colors.blueGrey,
    fontSize: 20,
    fontWeight: FontWeight.bold,
  );
  var colonStyle = TextStyle(
    color: Colors.brown,
    fontSize: 25,
    fontWeight: FontWeight.bold,
  );
  var valueStyle = TextStyle(
    color: Colors.teal,
    fontSize: 20,
    fontStyle: FontStyle.italic,
  );
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Day2 Dart Lab",
          style: TextStyle(
            color: Colors.white,
          ),
        ),
        backgroundColor: Colors.teal,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Center(
              child: Text(
                "Day2 Dart Code",
                style: TextStyle(
                  color: Colors.blue,
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
                // textAlign: TextAlign.center,
              ),
            ),
            // date time
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              spacing: 5,
              children: [
                Text(
                  "Date Time",
                  style: titleStyle,
                ),
                Text(
                  ":",
                  style: colonStyle,
                ),
                Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    Text(
                      "${DateTime.now()}",
                      style: valueStyle,
                    ),
                    Text(
                      "Today",
                      style: valueStyle.copyWith(
                        color: Colors.blue,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            CustomListTileWidget(
              titleStyle: titleStyle,
              colonStyle: colonStyle,
              valueStyle: valueStyle,
              context: context,
              leadingText: "1.",
              title: "Dart",
              subtitle: "Dart is programming language",
              trailing: Icons.connected_tv,
            ),
            CustomListTileWidget(
              titleStyle: titleStyle,
              colonStyle: colonStyle,
              valueStyle: valueStyle,
              context: context,
              leadingText: "2.",
              title: "Flutter SDK",
              subtitle: "Software Development Kit",
              trailing: Icons.flutter_dash,
            ),
          ],
        ),
      ),
    );
  }
}


