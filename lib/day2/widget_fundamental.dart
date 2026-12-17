import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:seca_flutter_project/day2/day2_dart_lab.dart';

class WidgetFundamental extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.purple,
        title: Text(
          "Widget Fundamental",
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          spacing: 20,
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: SizedBox(
                width: 100,
                height: 100,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: Colors.amber,
                  ),
                ),
              ),
            ),
            // loading
            CircularProgressIndicator(
              color: Colors.blue,
              strokeWidth: 20,
            ),
            LinearProgressIndicator(
              color: Colors.green,
            ),
            RefreshProgressIndicator(
              color: Colors.red,
            ),
            // ios loader
            CupertinoActivityIndicator(
              radius: 50,
              color: Colors.deepOrange,
            ),
            Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                color: Colors.indigo,
                borderRadius: BorderRadius.circular(30),
                boxShadow: [
                  BoxShadow(
                    color: Colors.lightGreenAccent,
                    offset: Offset(5, 5),
                    blurRadius: 10,
                  ),
                  BoxShadow(
                    color: Colors.orangeAccent,
                    offset: Offset(-5, -5),
                    blurRadius: 10,
                  ),
                  // BoxShadow(
                  //   color: Colors.purpleAccent,
                  //   offset: Offset(20, 40),
                  //   blurRadius: 10,
                  // ),
                ],
                gradient: SweepGradient(
                  colors: [
                    Colors.red,
                    Colors.orange,
                    Colors.yellow,
                    Colors.green,
                    Colors.blue,
                    Colors.purple,
                  ],
                  center: Alignment.center,
                  // begin: Alignment.bottomLeft,
                  // end: Alignment.topRight,
                ),
              ),
              child: Center(
                child: CupertinoActivityIndicator(
                  color: Colors.white,
                  radius: 40,
                ),
              ),
            ),
            Icon(
              Icons.settings,
              size: 50,
              color: Colors.green,
              fontWeight: FontWeight.w900,
              shadows: [
                Shadow(
                  color: Colors.grey,
                  blurRadius: 5,
                  offset: Offset(5, 10),
                ),
              ],
            ),
            Image.asset(
              "assets/festivals.jpg",
              height: 200,
              width: 200,
              errorBuilder: (b, o, s) {
                return errorImageWidget();
              },
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).push(
            // MaterialPageRoute(
            CupertinoPageRoute(
              builder: (ctx) {
                return Day2DartLab();
              },
            ),
          );
        },
        backgroundColor: Colors.deepPurple,
        tooltip: "Open Dart Lab",
        child: Icon(
          Icons.code,
          color: Colors.white,
        ),
      ),
    );
  }

  Container errorImageWidget() {
    return Container(
      height: 200,
      width: 200,
      decoration: BoxDecoration(
        color: Colors.red.withValues(
          alpha: 0.4,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Center(
        child: Icon(
          Icons.image_not_supported,
          color: Colors.red,
          size: 80,
        ),
      ),
    );
  }
}
