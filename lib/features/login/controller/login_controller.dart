import 'package:flutter/material.dart';

class Authcontroller extends ChangeNotifier{
  bool obscurePassword = true;

  void toggleobscurepasword(){
    obscurePassword = !obscurePassword;
    notifyListeners();
  }
}