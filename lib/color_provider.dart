import 'dart:math';
import 'package:flutter/material.dart';

class ColorChangeProvider extends ChangeNotifier {
  Color backgroundColor = Colors.black;
  Color textColor = Colors.white;

  List<Color> colorList = [
    Colors.blue,
    Colors.brown,
    Colors.blueGrey,
    Colors.green,
    Colors.yellow,
    Colors.red,
    Colors.orange,
    Colors.amberAccent,
    Colors.pinkAccent,
    Colors.indigo,
    Colors.deepPurple
  ];

  void changeColor() {
    int index = Random().nextInt(colorList.length);
    backgroundColor = colorList[index];
    textColor = colorList[(index + 1) % colorList.length];
    notifyListeners();
  }
}