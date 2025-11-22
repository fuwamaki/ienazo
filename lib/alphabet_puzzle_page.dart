import 'package:flutter/material.dart';

class AlphabetPuzzlePage extends StatefulWidget {
  const AlphabetPuzzlePage({super.key});

  @override
  State<AlphabetPuzzlePage> createState() => _AlphabetPuzzlePageState();
}

class _AlphabetPuzzlePageState extends State<AlphabetPuzzlePage> {
  String _selectedLetter = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('アルファベットパズル')),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Wrap(
            spacing: 8.0,
            runSpacing: 8.0,
            alignment: WrapAlignment.center,
            children: List.generate(26, (index) {
              final letter = String.fromCharCode(65 + index);
              return GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedLetter = letter;
                  });
                },
                child: Container(
                  width: 50,
                  height: 50,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.black),
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  child: Text(letter, style: const TextStyle(fontSize: 18)),
                ),
              );
            }),
          ),
          const SizedBox(height: 32),
          Container(
            width: 200,
            height: 50,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.black),
              borderRadius: BorderRadius.circular(8.0),
            ),
            child: Text(_selectedLetter, style: const TextStyle(fontSize: 18)),
          ),
        ],
      ),
    );
  }
}
