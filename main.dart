import 'package:flutter/material.dart';

/*
The purpose of this syntax is to import the Flutter Material Design library.
This gives access to built-in UI widgets based on Google's Material Design.

- import: Dart keyword to include external libraries
- package:flutter/: path to Flutter's Material package
- this is Essential for building flutter apps w/ a standard UI.
*/

void main() { // Entry point of a flutter app
  runApp(const MyApp()); //runApp() that initialize the app and attched the root widget(MyApp) to the screen,
  // creates an instance of the MyApp widget, that marked cont for compile-time (immutable)
}

/*
Entry point of the Flutter app.

- void main(): Starting point of any Dart/Flutter app
- runApp(): Attaches root widget to screen
- const MyApp(): Creates a constant instance of the app's main widget
*/

class MyApp extends StatelessWidget {
  //MyApp is a custom class that extends StatelessWidget
  //StatelessWidget - base class for widgets that do not hold mutable state
  const MyApp({super.key}); //constructor

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp( //app structure
      title: 'Hello Flutter',
      theme: ThemeData(
        scaffoldBackgroundColor:Colors.cyan,
        primarySwatch: Colors.blue,
      ),
      home: const MyHomePage(), //initial screen
    );
  }
}

/*
MyApp is the root widget of the application.

- StatelessWidget: No mutable state
- MaterialApp: Sets up navigation, themes, and home screen
- title: Shown in app switcher
- theme: Sets primary color theme
- home: First screen shown (MyHomePage)
*/

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Scaffold provides the basic visual layout structure (AppBar, Body, etc.)
      appBar: AppBar(
        title: const Text('Hello Flutter App'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.network('assets/ironman.jpg',
              width: 500,
              height: 500,),
            const SizedBox(height: 20),
            const Text(
                'I R O N  M A N - (MARVEL)',
                style:TextStyle(fontSize: 60, fontWeight: FontWeight.bold)
            ),
            const SizedBox(height: 30),
            const Text(
                'Tony Stark, a brilliant billionaire, genius inventor, and head of Stark Industries, a leading weapons manufacturer, is in Afghanistan to demonstrate his new "Jericho" missile. After the demonstration, his convoy is ambushed by a terrorist group called the Ten Rings. Stark is critically wounded by a missile from his own company and is captured.'
                'While imprisoned, he discovers a fellow captive and doctor, Ho Yinsen, who implants an electromagnet in Stark'
                'chest to prevent shrapnel from reaching his heart. The Ten Rings force Stark to build a Jericho missile for them, but instead, with Yinsen'
                'help, he secretly constructs a miniature Arc Reactor to power the electromagnet and a rudimentary suit of armor (the Mark I) to escape. Yinsen sacrifices himself to buy Stark time to power up the suit. Stark battles his way out of the cave, destroying the weapons cache, and crashes in the desert.',
                style:TextStyle(fontSize: 20)
            )
          ],
        ),
      ),
    );
  }
}