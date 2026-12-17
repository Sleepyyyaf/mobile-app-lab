import 'package:flutter/material.dart';
import 'package:mobile_app_sleepyaf/components/block.dart';
import 'package:mobile_app_sleepyaf/screen/home.dart';

void main() {
 runApp(const Sleepy());
}

class Sleepy extends StatefulWidget {
  const Sleepy({super.key});

  @override
  State<Sleepy> createState() => _SleepyState();

}
class _SleepyState extends State<Sleepy> {
  ThemeMode _themeMode = ThemeMode.light;

    void _toggleTheme() {
      setState(() {
        if (_themeMode == ThemeMode.light) {
          _themeMode = ThemeMode.dark;
        } else {
          _themeMode = ThemeMode.light;
        }
        // Toggle the theme mode between light and dark
        
      });
    }
  


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: _themeMode,
      home: HomePage(
        isDarkMode: _themeMode == ThemeMode.dark,
        onToggleTheme: _toggleTheme,
      ),
    );
  }
}