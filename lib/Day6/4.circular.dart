import 'package:flutter/material.dart';
import 'package:circular_menu/circular_menu.dart';
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home:CircularMenuEx()
    );
  }
}

class CircularMenuEx extends StatefulWidget {
  const CircularMenuEx({super.key});

  @override
  State<CircularMenuEx> createState() => _CircularMenuExState();
}

class _CircularMenuExState extends State<CircularMenuEx> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CircularMenu(
          alignment: AlignmentGeometry.center,
          toggleButtonColor: Colors.grey,
          items: [
        CircularMenuItem(icon: Icons.home, onTap: () {
          // callback
        },color: Colors.blue,),
        CircularMenuItem(icon: Icons.search, onTap: () {
          //callback
        },color: Colors.amber,),
        CircularMenuItem(icon: Icons.settings, onTap: () {
          //callback
        },color: Colors.deepPurpleAccent),
        CircularMenuItem(icon: Icons.star, onTap: () {
          //callback
        }),
        CircularMenuItem(icon: Icons.pages, onTap: () {
          //callback
        },color: Colors.greenAccent,),
      ])
    );
  }
}

