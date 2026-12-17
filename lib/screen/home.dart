import "package:flutter/material.dart";
import 'package:mobile_app_sleepyaf/components/block.dart';
import 'package:mobile_app_sleepyaf/components/mood_selector.dart';

class HomePage extends StatelessWidget {
  final bool isDarkMode;
  final void Function() onToggleTheme;

  const HomePage({
    super.key,
    required this.isDarkMode,
    required this.onToggleTheme,
  });


  void doSomething() {
    print("Menu button pressed");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.menu),
            onPressed: doSomething ,
          ),
          backgroundColor: Colors.red,
          title: const Text('Profile'),
          centerTitle: false,
          actions: [
            IconButton(
              icon: Icon(isDarkMode ? Icons.dark_mode : Icons.light_mode),
              onPressed: onToggleTheme,
            ),
          ],
        ),
        body:  Center(
          child: Column(
            children: [
            const SizedBox(height: 20,),
            ClipOval(
              child: Image.asset(
                'assets/image/Amba Tu Kang copy.jpeg',
                width: 200,
                height: 200,
                fit: BoxFit.cover
              ),
            ),
            const SizedBox(height: 10,),
            const Text("Amba Tu Kang", 
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 6
              ),
                decoration: BoxDecoration(
                color: const Color.fromARGB(255, 231, 48, 115),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.school, color: Color.fromARGB(255, 236, 249, 247), size: 16,),
                  SizedBox(width: 4,),
                  Text("Student", style: TextStyle(color: Colors.white, fontSize: 16)
                  ),
                ]
              )
            ),
            const SizedBox(height: 40),
            const MoodSelector(),
            
            const SizedBox(height: 40),
              const Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Block(
                      "Fish",
                      "assets/image/Ikan.jpeg",
                      colour: Color.fromARGB(255, 76, 175, 160),
                    ),
                    Block(
                      "Fish",
                      "assets/image/Ikan.jpeg",
                      colour: Colors.green,     
                    ),
                    Block(
                      "Fish",
                      "assets/image/Ikan.jpeg",
                      colour: Colors.blue,
                    ),
                    Block(
                      "Fish",
                      "assets/image/Ikan.jpeg",
                      colour: Colors.purpleAccent,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
  }
}
