import 'package:flutter/material.dart';

class ResultCard extends StatelessWidget {
  final double result;
  final String unit;

  const ResultCard({
    super.key,
    required this.result,
    required this.unit,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
  width: double.infinity,
  padding: const EdgeInsets.all(16),
  decoration: BoxDecoration(
    color: Colors.blue.shade100,
    borderRadius: BorderRadius.circular(12),
  ),
  child: Column(
    children: [
      const Align(
        alignment: Alignment.centerLeft,
        child: Text(
          "Result:",
          style: TextStyle(color: Colors.grey),
        ),
      ),
      const SizedBox(height: 5),
      Text(
        "${result.toStringAsFixed(3)} $unit",
        style: const TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.bold,
          color: Colors.blue,
        ),
      ),
    ],
  ),
);
  }}