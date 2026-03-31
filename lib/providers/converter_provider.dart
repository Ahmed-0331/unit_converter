
import 'package:flutter/material.dart';

class ConverterProvider extends ChangeNotifier {
  String category = "Length";

  String fromUnit = "Meter";
  String toUnit = "Kilometer";

  double inputValue = 0;
  double result = 0;

  bool isDark = false;

  void toggleTheme() {
    isDark = !isDark;
    notifyListeners();
  }

  void setCategory(String value) {
    category = value;

    if (value == "Length") {
      fromUnit = "Meter";
      toUnit = "Kilometer";
    } else if (value == "Weight") {
      fromUnit = "Gram";
      toUnit = "Kilogram";
    } else {
      fromUnit = "Celsius";
      toUnit = "Fahrenheit";
    }

    convert();
  }

  void setFromUnit(String value) {
    fromUnit = value;
    convert();
  }

  void setToUnit(String value) {
    toUnit = value;
    convert();
  }

  void setInput(double value) {
    inputValue = value;
    convert();
  }

  void swapUnits() {
    final temp = fromUnit;
    fromUnit = toUnit;
    toUnit = temp;
    convert();
  }

  void convert() {
    if (category == "Length") {
      result = convertLength(inputValue, fromUnit, toUnit);
    } else if (category == "Weight") {
      result = convertWeight(inputValue, fromUnit, toUnit);
    } else {
      result = convertTemp(inputValue, fromUnit, toUnit);
    }
    notifyListeners();
  }

  double convertLength(double value, String from, String to) {
    Map<String, double> units = {
      "Meter": 1,
      "Kilometer": 1000,
      "Centimeter": 0.01,
      "Millimeter": 0.001,
      "Mile": 1609,
      "Inch": 0.0254,
      "Foot": 0.3048,
    };
    return value * units[from]! / units[to]!;
  }

  double convertWeight(double value, String from, String to) {
    Map<String, double> units = {
      "Gram": 1,
      "Kilogram": 1000,
      "Pound": 453.592,
      "Ounce": 28.3495,
    };
    return value * units[from]! / units[to]!;
  }

  double convertTemp(double value, String from, String to) {
    if (from == "Celsius" && to == "Fahrenheit") {
      return (value * 9 / 5) + 32;
    } else if (from == "Fahrenheit" && to == "Celsius") {
      return (value - 32) * 5 / 9;
    } else if (from == "Celsius" && to == "Kelvin") {
      return value + 273.15;
    } else if (from == "Kelvin" && to == "Celsius") {
      return value - 273.15;
    }
    return value;
  }
}

