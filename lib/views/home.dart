import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quick_vault/viewmodels/theme_notifier.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeNotifier = Provider.of<ThemeNotifier>(context);
    return Scaffold(
      floatingActionButton: FloatingActionButton(
          onPressed: () {
            themeNotifier.toggleTheme();
          },
          child: const Icon(Icons.brightness_6)),
      appBar: AppBar(
        title: const Text("Home"),
      ),
      body: SafeArea(
        child: Center(
          child: Text(themeNotifier.isDarkMode() ? "Dark" : "Light"),
        ),
      ),
    );
  }
}
