import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:seca_flutter_project/day2/widget_fundamental.dart';
import 'package:seca_flutter_project/day3/custom_widgets.dart';
import 'package:seca_flutter_project/widgets/custom_list_tile.dart';

void main() {
  runApp(HomePage());
}

class HomePage extends StatelessWidget {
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
  var menus = <String, Widget>{
    "Day1: Your First Flutter App": const Text("Day1"),
    "Day2: Widget Fundamentals": const WidgetFundamental(),
    "Day3: Custom Widgets and Dart Functions ": const CustomWidgets(),
    "Day4: something": const Text("dfdf"),
  };

  @override
  Widget build(BuildContext context) {
    var count = 0;
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text(
            "Day Menus",
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: Colors.teal,
        ),
        body: SingleChildScrollView(
          child: Builder(
            builder: (context) {
              return Column(
                children: [
                  for (var m in menus.entries)
                    CustomListTileWidget(
                      titleStyle: titleStyle,
                      colonStyle: colonStyle,
                      valueStyle: valueStyle,
                      context: context,
                      leadingText: "${++count}",
                      title: m.key,
                      subtitle: "N/A",
                      trailing:
                          Icons.arrow_right_alt_rounded,
                      onPressed: () {
                        Navigator.of(context).push(
                          CupertinoPageRoute(
                            builder: (ctx) => m.value,
                          ),
                        );
                      },
                    ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
