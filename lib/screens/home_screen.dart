
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/converter_provider.dart';
import '../widgets/converter_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ConverterProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Unit Converter"),
        actions: [
          IconButton(
            icon: Icon(provider.isDark ? Icons.dark_mode : Icons.light_mode),
            onPressed: provider.toggleTheme,
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: ["Length", "Weight", "Temperature"]
                    .map((e) => ChoiceChip(
                  label: Text(e),
                  selected: provider.category == e,
                  onSelected: (_) => provider.setCategory(e),
                ))
                    .toList(),
              ),
              const SizedBox(height: 20),
              const ConverterCard(),
            ],
          ),
        ),
      ),
    );
  }
}

