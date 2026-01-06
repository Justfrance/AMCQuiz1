import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp( 
    // #1 Root Material app: ito yung pinaka-main ng app kung saan siniset ang theme at unang screen
    title: 'Week 1 - All 8 Widgets',
    theme: ThemeData(primarySwatch: Colors.teal),
    home: const HomeScreen(),
  );
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold( 
    // #2 Nagpo-provide ng basic page layout tulad ng app bar at body
    appBar: AppBar( 
      // #3 Top bar ng app na nagpapakita ng title
      title: const Text('All Widgets')
    ), 
    body: Center( 
      // #7 Ini-center ang child widget sa screen
      child: Container( 
        // #8 Nag-aadd ng padding at nagho-hold ng content
        padding: const EdgeInsets.all(20),
        child: Column( 
          // #6 Ina-arrange ang widgets vertically (pababa)
          children: [
            Row( 
              // #5 Ina-arrange ang widgets horizontally (pahalang)
              children: [
                const Icon(Icons.star),
                const Text('Flutter'), 
                // #4 Nagdi-display ng text na "Flutter" sa screen
              ],
            ),
          ],
        ),
      ),
    ),
  );
}
