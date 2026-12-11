import 'package:flutter/material.dart';

void main() {
  runApp(HomePage());
}

class HomePage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          centerTitle: false,
          title: Text(
            "Flutter App",
            style: TextStyle(color: Colors.white),
          ),
          actions: [
            Text(
              "Welcome, Hari",
              style: TextStyle(
                color: Colors.yellow,
                fontWeight: FontWeight.bold,
              ),
            ),
            IconButton(
              onPressed: () {},
              icon: Icon(
                Icons.logout,
                color: Colors.white,
              ),
            ),
          ],
          backgroundColor: Colors.blue,
          leading: IconButton(
            onPressed: () {},
            icon: Icon(
              Icons.menu,
              color: Colors.amber,
            ),
          ),
          elevation: 4,
          shadowColor: Colors.amber,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(35),
            // borderRadius: BorderRadius.only(
            //   bottomLeft: Radius.circular(30),
            //   topRight: Radius.circular(30),
            // ),
            side: BorderSide(
              color: Colors.deepOrange,
              width: 4,
            ),
          ),
        ),
        body: Column(
          children: [
            Container(
              height: 200,
              width: 200,
              margin: EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.teal,
                shape: BoxShape.rectangle,
                borderRadius: BorderRadius.circular(40),
                border: Border.all(
                  color: Colors.purpleAccent,
                  width: 2,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.yellow,
                    offset: Offset(10, 10),
                    blurRadius: 12,
                    spreadRadius: 3,
                  ),
                  BoxShadow(
                    color: Colors.pinkAccent,
                    offset: Offset(-10, -10),
                    blurRadius: 12,
                    spreadRadius: 3,
                  ),
                ],
              ),
              padding: EdgeInsets.all(20),
              child: Center(
                child: Text(
                  "Container Design",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            Text.rich(
              TextSpan(
                text: "Container",
                style: TextStyle(
                  color: Colors.red,
                  fontSize: 50,
                ),
                children: [
                  TextSpan(
                    text: " Design",
                    style: TextStyle(
                      color: Colors.yellow,
                      fontSize: 60,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {},
          backgroundColor: Colors.blue,
          shape: CircleBorder(),
          mouseCursor: SystemMouseCursors.click,
          child: Icon(
            Icons.photo,
            color: Colors.amber,
          ),
        ),
        floatingActionButtonLocation:
            FloatingActionButtonLocation.centerFloat,
      ),
    );
  }
}
