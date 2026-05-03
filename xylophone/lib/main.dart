import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

void main() {
  runApp(const XylophoneApp());
}

class XylophoneApp extends StatelessWidget {
  const XylophoneApp({super.key});

  static final AudioPlayer _player = AudioPlayer();

  static Future<void> _playNote(int noteNumber) async {
    await _player.play(AssetSource('audio/note$noteNumber.wav'));
  }

  Widget _buildKey({required Color color, required int noteNumber}) {
    return Expanded(
      child: TextButton(
        style: TextButton.styleFrom(
          backgroundColor: color,
          shape: const RoundedRectangleBorder(),
        ),
        onPressed: () => _playNote(noteNumber),
        child: const SizedBox.shrink(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: const Color(0xFFF8FAFC),
        body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildKey(color: const Color(0xFFE0F2FE), noteNumber: 1),
              _buildKey(color: const Color(0xFFBAE6FD), noteNumber: 2),
              _buildKey(color: const Color(0xFF7DD3FC), noteNumber: 3),
              _buildKey(color: const Color(0xFF38BDF8), noteNumber: 4),
              _buildKey(color: const Color(0xFF0EA5E9), noteNumber: 5),
              _buildKey(color: const Color(0xFF0284C7), noteNumber: 6),
              _buildKey(color: const Color(0xFF0369A1), noteNumber: 7),
            ],
          ),
        ),
      ),
    );
  }
}
