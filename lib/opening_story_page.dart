import 'package:flutter/material.dart';
import 'alphabet_puzzle_page.dart';

class OpeningStoryPage extends StatefulWidget {
  const OpeningStoryPage({super.key});

  @override
  State<OpeningStoryPage> createState() => _OpeningStoryPageState();
}

class _OpeningStoryPageState extends State<OpeningStoryPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;

  final List<String> _storyTexts = [
    'われわれは、たからものハンター。たからものがほしくてたまらない。',
    'せんじつ、ざいほうがねむっているといういせきがある、というじょうほうをつかんだ',
    'たいへんくろうしたが、ついにそのいせきをみつけることにせいこうした',
    'いせきのなかにはいると、『たからものはこのなか』とかかれたドアをみつけた。かぎがかかっていた。',
    'ドアにはかぎあなはなく、アルファベットらしきものをうめこめそうなボードと、スクリーンがドアについてきた',
    'アルファベットのひとつをさわると、スクリーンにもじがうつされた。どうやらありかをしめしていそうだ。',
  ];

  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 1),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(_controller);
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _showNextText() {
    if (_currentIndex < _storyTexts.length - 1) {
      _controller.reverse().then((_) {
        setState(() {
          _currentIndex++;
        });
        _controller.forward();
      });
    } else {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black.withOpacity(0.8),
      appBar: AppBar(title: const Text('オープニングストーリー')),
      body: GestureDetector(
        onTap: _showNextText,
        child: Center(
          child: FadeTransition(
            opacity: _fadeAnimation,
            child: _currentIndex + 1 < _storyTexts.length
                ? Text(
                    _storyTexts[_currentIndex],
                    style: const TextStyle(
                      fontSize: 16,
                      height: 1.5,
                      color: Colors.white,
                    ),
                    textAlign: TextAlign.center,
                  )
                : Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        _storyTexts[_currentIndex],
                        style: const TextStyle(
                          fontSize: 16,
                          height: 1.5,
                          color: Colors.white,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const AlphabetPuzzlePage(),
                            ),
                          );
                        },
                        child: const Text('はじめる'),
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}
