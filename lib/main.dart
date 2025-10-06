import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Flex & Wrap Shopping Example')),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Flex Example: Product Banner
              const Text(
                'Featured Products:',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Flex(
                direction: Axis.horizontal,
                children: [
                  Expanded(
                    flex: 3,
                    child: Container(
                      height: 100,
                      color: Colors.purple,
                      child: const Center(
                        child: Text('Banner', style: TextStyle(color: Colors.white)),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    flex: 1,
                    child: Container(
                      height: 100,
                      color: Colors.teal,
                      child: const Center(
                        child: Text('Ad', style: TextStyle(color: Colors.white)),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 30),

              // Wrap Example: Categories
              const Text(
                'Categories:',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8.0,
                runSpacing: 8.0,
                children: [
                  'Shoes', 'Clothes', 'Accessories', 'Electronics', 'Books', 'Toys', 'Home'
                ].map((category) => Chip(
                      label: Text(category),
                      backgroundColor: Colors.orange.shade200,
                    )).toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
