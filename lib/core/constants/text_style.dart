import 'package:flutter/material.dart';

class AppTextStyles {
  AppTextStyles._();
  
  static const String _fontFamily = 'PixelFont';
  
  static const TextStyle titleLarge = TextStyle(
    fontFamily: _fontFamily,
    fontSize: 50.0,
    fontWeight: FontWeight.bold,
  );
  
  static const TextStyle titleMedium = TextStyle(
    fontFamily: _fontFamily,
    fontSize: 40.0,
    fontWeight: FontWeight.bold,
  );
  
  static const TextStyle titleSmall = TextStyle(
    fontFamily: _fontFamily,
    fontSize: 35.0,
    fontWeight: FontWeight.bold,
  );
  
  static const TextStyle bodyLarge = TextStyle(
    fontFamily: _fontFamily,
    fontSize: 32.0,
    fontWeight: FontWeight.bold,
  );
  
  static const TextStyle bodyMedium = TextStyle(
    fontFamily: _fontFamily,
    fontSize: 25.0,
  );
  
  static const TextStyle bodySmall = TextStyle(
    fontFamily: _fontFamily,
    fontSize: 20.0,
  );
  
  static const TextStyle bodyExtraSmall = TextStyle(
    fontFamily: _fontFamily,
    fontSize: 18.0,
    fontWeight: FontWeight.bold,
  );
  
  static const TextStyle buttonLarge = TextStyle(
    fontFamily: _fontFamily,
    fontSize: 32.0,
    fontWeight: FontWeight.bold,
  );
  
  static const TextStyle buttonMedium = TextStyle(
    fontFamily: _fontFamily,
    fontSize: 20.0,
  );
  
  static const TextStyle username = TextStyle(
    fontFamily: _fontFamily,
    fontSize: 32.0,
    fontWeight: FontWeight.bold,
  );
  
  static const TextStyle highScore = TextStyle(
    fontFamily: _fontFamily,
    fontSize: 32.0,
    fontWeight: FontWeight.bold,
  );
  
  static const TextStyle storeTitle = TextStyle(
    fontFamily: _fontFamily,
    fontSize: 60.0,
    color: Colors.white,
  );
  
  static const TextStyle storeItemName = TextStyle(
    fontFamily: _fontFamily,
    fontSize: 35.0,
    color: Colors.white,
  );
  
  static const TextStyle storeItemPrice = TextStyle(
    fontFamily: _fontFamily,
    fontSize: 35.0,
    color: Colors.white,
  );
  
  static const TextStyle coinAmount = TextStyle(
    fontFamily: _fontFamily,
    fontSize: 50.0,
    color: Colors.white,
  );
}
