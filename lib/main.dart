import 'package:flutter/material.dart';
import 'opening_story_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'いえなぞ',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const PuzzleListPage(),
    );
  }
}

class PuzzleListPage extends StatelessWidget {
  const PuzzleListPage({super.key});

  @override
  Widget build(BuildContext context) {
    // ダミーデータのリスト
    final puzzles = ['謎解き 1: ローマ字といせきのたからもの'];

    return Scaffold(
      appBar: AppBar(title: const Text('いえなぞ')),
      body: ListView.builder(
        itemCount: puzzles.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(puzzles[index]),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const OpeningStoryPage(),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
