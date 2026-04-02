import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/converter_provider.dart';
import '../widgets/input_field.dart';
import '../widgets/dropdown_field.dart';
import '../widgets/result_card.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final Map<String, List<String>> units = {
    "Length": ["Meter", "Kilometer", "Centimeter"],
    "Weight": ["Gram", "Kilogram"],
    "Temp": ["Celsius", "Fahrenheit", "Kelvin"],
  };

  @override
Widget build(BuildContext context) {
  final provider = Provider.of<ConverterProvider>(context);

  return Scaffold(
    appBar: AppBar(title: Text("Unit Converter")),
    body: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
            
          Row(
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  children: ["Length", "Weight", "Temp"].map((e) {
    final isSelected = provider.category == e;

    return Expanded(
      child: GestureDetector(
        onTap: () => provider.setCategory(e),
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 4),
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: isSelected ? Colors.blue : Colors.grey.shade200,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Center(
            child: Text(
              e,
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }).toList(),
),

          /// Your widgets here 👇
          InputField(onChanged: provider.setInput),

          DropdownField(
            label: "From",
            value: provider.fromUnit,
            items: units[provider.category]!,
            onChanged: (val) => provider.setFromUnit(val!),
          ),

          IconButton(
            icon: Icon(Icons.swap_vert),
            onPressed: provider.swapUnits,
          ),

          DropdownField(
            label: "To",
            value: provider.toUnit,
            items: units[provider.category]!,
            onChanged: (val) => provider.setToUnit(val!),
          ),

          ResultCard(
            result: provider.result,
            unit: provider.toUnit,
          ),
        ],
      ),
    ),
  );
}
}