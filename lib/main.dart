import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo Stack',
      home: HomePage(),
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        title: Text("Widget Stack"),
        centerTitle: true,
      ),
      body: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            top: 30.0,
            left: 30.0,
            child: buildBox("Box 1", 250.0, 250.0, Colors.greenAccent),
          ),

          Positioned(
            top: 70.0,
            left: 60.0,
            child: buildBox("Box 2", 250.0, 250.0, Colors.redAccent),
          ),

          Positioned(
            top: 130.0,
            left: 90.0,
            child: buildBox("Box 3", 250.0, 250.0, Colors.orangeAccent),
          ),

          Positioned(
            top: 170.0,
            left: 120.0,
            child: buildBox("Box 4", 250.0, 250.0, Colors.blueAccent),
          ),

          Positioned(bottom: 50.0, right: 130.0, child: buildColumnButton()),
        ],
      ),
    );
  }

  ////////////////////////////////////////////////////////////
  Container buildBox(texte, height, width, color) {
    return Container(
      padding: EdgeInsets.all(5),
      color: color,
      width: width,
      height: height,
      child: Text(
        texte,
        style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
      ),
    );
  }

  //cette méthode permet de créer une colone de boutton
  Row buildColumnButton() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        FloatingActionButton(
          onPressed: () {},
          backgroundColor: Colors.red,
          child: Icon(Icons.settings, color: Colors.white),
        ),
        const SizedBox(height: 5.0),
        FloatingActionButton(
          onPressed: () {},
          backgroundColor: Colors.green,
          child: Icon(Icons.phone, color: Colors.white),
        ),
        const SizedBox(height: 5.0),
        FloatingActionButton(
          onPressed: () {},
          backgroundColor: Colors.grey.shade200,
          child: Icon(Icons.camera, color: Colors.black),
        ),
      ],
    );
  }
}
