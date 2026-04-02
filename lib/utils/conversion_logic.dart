class ConversionLogic {
  static double convert(
      String category, double value, String from, String to) {
    if (category == "Length") {
      return _length(value, from, to);
    } else if (category == "Weight") {
      return _weight(value, from, to);
    } else {
      return _temperature(value, from, to);
    }
  }

  static double _length(double value, String from, String to) {
    Map<String, double> units = {
      "Meter": 1,
      "Kilometer": 1000,
      "Centimeter": 0.01,
    };

    return value * units[from]! / units[to]!;
  }

  static double _weight(double value, String from, String to) {
    Map<String, double> units = {
      "Gram": 1,
      "Kilogram": 1000,
    };

    return value * units[from]! / units[to]!;
  }

  static double _temperature(double value, String from, String to) {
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