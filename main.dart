import 'package:flutter/material.dart';

/*the purpose of this syntax is to import the flutter material design library
widgets and tools for building a material design UI(google design system)

import - is a dart keyword to include external libraries

import 'package:flutter/material.dart'; - refers to the material design package include
w/ flutter, containing widgets

This is essential for building Flutter Apps w/ a standard UI

 */

void main(){
  runApp(const MyApp() as Widget);
}

/*
The entry point of the flutter app

void main() - main function, the starting point of any Dart program

runApp() - is a flutter function that initialize the app and attach the root widget (MyApp) to the screen

const MyApp() - creates an instance of the MyApp class, marked as a constant


*/

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override //indicates that the method override the "build" method from StatelessWidget
  Widget build(BuildContext context) {
    return MaterialApp(

    title: 'Hello Flutter',
    theme: ThemeData(
          primarySwatch: Colors.purple,
), // ThemeData
  home: const MyHomePage(),
  ); //MaterialApp
}
}


class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: const Text('Movie')
      ), //AppBar
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.network('https://imgix.ranker.com/user_node_img/4393/87851325/original/87851325-photo-u586680478?auto=format&q=60&fit=crop&fm=pjpg&dpr=2&w=650',
              width: 500,
              height: 500,
            ), //Image.network
            const SizedBox(height: 50),
            const Text (
              'Title: Zombieverse',
              style: TextStyle(fontSize: 30),
            ),
            const Text (
              'Zombieverse is a reality series set in South Korean capital Seoul, where a group of survivors must work together to survive as they look for water, food transport, and shelter. The contestants are given different tasks every day to complete to earn the supplies they need. If any of them are bitten, they must be left behind. The series is produced by Park Jin-kyung and Moon Sang-don, with a writing team led by Yoo Jin-young. The show is expected to air before the end of 2023, and it is anticipated to be a success due to the collaboration of the art team behind ',
              style: TextStyle(fontSize: 20),
            ),//Text
          ],
        ), //Column
      ), //Center
    );
  }

/*
define as a root widget or main container

class MyApp - declares a custom class that extends StatelessWidget

StatelessWidget - flutter base class for widgets that don't change state (static UI)

const MyApp({super.key}) - constructor. w/ super.key passing an optional "key"

parameter to the parent StatelessWidget

Keys are used to identify the widget uniquely.

const - ensure that the constructor creates a immutable instance.

--------------------------------------------------------------------------------

Widget build(BuildContext context) - provide contextual information about widgets
position in the widget tree

MaterialApp - flutter widget that sets up the apps core structure, include
navigation, theme, home screen.

title: 'Hello Flutter', - sets the app title, visible on the device task switcher

theme: ThemeData(primarySwatch: Colors.purple), - defines the apps visual theme
w/ color purple as the primary color.

home: const MyHomePage(), - sets the home screen to an instance of the homepage widget.


*/
  }