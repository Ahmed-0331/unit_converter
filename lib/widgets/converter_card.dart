
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/converter_provider.dart';

class ConverterCard extends StatelessWidget {
  const ConverterCard({super.key});

  List<String> getUnits(String category) {
    if (category == "Length") {
      return ["Meter", "Kilometer", "Centimeter", "Mile", "Inch", "Foot"];
    } else if (category == "Weight") {
      return ["Gram", "Kilogram", "Pound", "Ounce"];
    } else {
      return ["Celsius", "Fahrenheit", "Kelvin"];
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ConverterProvider>(context);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 400),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: provider.isDark
              ? [Colors.grey.shade900, Colors.black]
              : [Colors.blue.shade100, Colors.purple.shade100],
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          TextField(
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: "Enter Value"),
            onChanged: (val) =>
                provider.setInput(double.tryParse(val) ?? 0),
          ),

          const SizedBox(height: 16),

          DropdownButtonFormField(
            value: provider.fromUnit,
            items: getUnits(provider.category)
                .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                .toList(),
            onChanged: (val) => provider.setFromUnit(val!),
          ),

          const SizedBox(height: 10),

          AnimatedRotation(
            turns: 0.5,
            duration: const Duration(milliseconds: 300),
            child: IconButton(
              icon: const Icon(Icons.swap_vert, size: 30),
              onPressed: provider.swapUnits,
            ),
          ),

          const SizedBox(height: 10),

          DropdownButtonFormField(
            value: provider.toUnit,
            items: getUnits(provider.category)
                .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                .toList(),
            onChanged: (val) => provider.setToUnit(val!),
          ),

          const SizedBox(height: 20),

          AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            child: Text(
              "${provider.result.toStringAsFixed(2)} ${provider.toUnit}",
              key: ValueKey(provider.result),
              style: const TextStyle(
                  fontSize: 26, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}




