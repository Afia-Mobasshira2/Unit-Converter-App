import 'package:flutter/material.dart';
import '../utils/conversion_logic.dart';

class ConverterProvider extends ChangeNotifier {
  String category = "Length";

  String fromUnit = "Meter";
  String toUnit = "Kilometer";

  double inputValue = 0;
  double result = 0;

  void setCategory(String value) {
    category = value;
    notifyListeners();
  }

  void setFromUnit(String value) {
    fromUnit = value;
    convert();
  }

  void setToUnit(String value) {
    toUnit = value;
    convert();
  }

  void setInput(String value) {
    inputValue = double.tryParse(value) ?? 0;
    convert();
  }

  void swapUnits() {
    String temp = fromUnit;
    fromUnit = toUnit;
    toUnit = temp;
    convert();
  }

  void convert() {
    result = ConversionLogic.convert(
      category,
      inputValue,
      fromUnit,
      toUnit,
    );
    notifyListeners();
  }
}