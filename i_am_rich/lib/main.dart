import 'package:flutter/material.dart';

void main() {
  runApp(const IAmRichApp());
}

class IAmRichApp extends StatelessWidget {
  const IAmRichApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'I Am Rich',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF264653)),
        scaffoldBackgroundColor: const Color(0xFF0E1A24),
        useMaterial3: true,
      ),
      home: const IAmRichScreen(),
    );
  }
}

class IAmRichScreen extends StatelessWidget {
  const IAmRichScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('I Am Rich'),
        centerTitle: true,
        backgroundColor: const Color(0xFF13293D),
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: _RichCard(
          title: 'I Am Rich',
          subtitle: 'Every day is a premium day.',
          child: _DiamondDisplay(),
        ),
      ),
    );
  }
}

class _RichCard extends StatelessWidget {
  const _RichCard({
    required this.title,
    required this.subtitle,
    required this.child,
  });

  final String title;
  final String subtitle;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 320,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: const LinearGradient(
          colors: [Color(0xFF16324F), Color(0xFF1D4E69)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x33000000),
            blurRadius: 20,
            offset: Offset(0, 12),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 34,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              letterSpacing: 1.3,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            subtitle,
            style: const TextStyle(color: Color(0xFFD8EBF7), fontSize: 14),
          ),
          const SizedBox(height: 22),
          child,
        ],
      ),
    );
  }
}

class _DiamondDisplay extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Image.network(
      'https://upload.wikimedia.org/wikipedia/commons/8/88/Diamond_icon.svg',
      height: 210,
      width: 210,
      fit: BoxFit.contain,
      errorBuilder: (context, error, stackTrace) => const Icon(
        Icons.diamond_rounded,
        size: 170,
        color: Color(0xFF7DD3FC),
      ),
    );
  }
}
