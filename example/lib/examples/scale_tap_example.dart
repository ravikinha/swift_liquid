import 'package:flutter/material.dart';
import 'package:swift_liquid/swift_liquid.dart';

class ScaleTapExample extends StatefulWidget {
  const ScaleTapExample({super.key});

  @override
  State<ScaleTapExample> createState() => _ScaleTapExampleState();
}

class _ScaleTapExampleState extends State<ScaleTapExample> {
  int _tapCount = 0;
  int _longPressCount = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Liquid Scale Tap'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Liquid Scale Tap Examples',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              'Tap count: $_tapCount | Long press: $_longPressCount',
              style: TextStyle(
                fontSize: 14,
                color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
              ),
            ),
            const SizedBox(height: 32),
            _buildExample(
              'Basic Scale Tap',
              'Simple tap with default settings',
              Colors.blue,
              SGestureDetector(
                onPressed: () {
                  setState(() => _tapCount++);
                },
                child: Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    color: Colors.blue,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Icon(Icons.favorite, color: Colors.white, size: 48),
                ),
              ),
            ),
            const SizedBox(height: 24),
            _buildExample(
              'Custom Scale',
              'Larger scale on press (1.2x)',
              Colors.green,
              SGestureDetector(
                scaleOnPress: 1.2,
                autoScaleBySize: false,
                onPressed: () {
                  setState(() => _tapCount++);
                },
                child: Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    color: Colors.green,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Icon(Icons.star, color: Colors.white, size: 48),
                ),
              ),
            ),
            const SizedBox(height: 24),
            _buildExample(
              'High Stretch Sensitivity',
              'More responsive to drag',
              Colors.orange,
              SGestureDetector(
                stretchSensitivity: 2.0,
                translateSensitivity: 1.5,
                onPressed: () {
                  setState(() => _tapCount++);
                },
                child: Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    color: Colors.orange,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Icon(Icons.bolt, color: Colors.white, size: 48),
                ),
              ),
            ),
            const SizedBox(height: 24),
            _buildExample(
              'Low Bounce',
              'Less spring bounce',
              Colors.purple,
              SGestureDetector(
                stretchSpringDamping: 25.0,
                onPressed: () {
                  setState(() => _tapCount++);
                },
                child: Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    color: Colors.purple,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Icon(Icons.music_note, color: Colors.white, size: 48),
                ),
              ),
            ),
            const SizedBox(height: 24),
            _buildExample(
              'Long Press',
              'Try long pressing this button',
              Colors.red,
              SGestureDetector(
                onPressed: () {
                  setState(() => _tapCount++);
                },
                onLongPress: () {
                  setState(() => _longPressCount++);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Long press detected!')),
                  );
                },
                child: Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Icon(Icons.touch_app, color: Colors.white, size: 48),
                ),
              ),
            ),
            const SizedBox(height: 24),
            _buildExample(
              'Brightness Effect',
              'Radial gradient brightness on tap',
              Colors.teal,
              SGestureDetector(
                enableBrightness: true,
                onPressed: () {
                  setState(() => _tapCount++);
                },
                child: Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    color: Colors.teal,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Icon(Icons.lightbulb, color: Colors.white, size: 48),
                ),
              ),
            ),
            const SizedBox(height: 24),
            _buildExample(
              'Text Button',
              'Works with any widget',
              Colors.indigo,
              SGestureDetector(
                onPressed: () {
                  setState(() => _tapCount++);
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                  decoration: BoxDecoration(
                    color: Colors.indigo,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Text(
                    'Tap Me',
                    style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildExample(String title, String description, Color color, Widget child) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 4),
        Text(
          description,
          style: TextStyle(
            fontSize: 14,
            color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
          ),
        ),
        const SizedBox(height: 16),
        Center(child: child),
      ],
    );
  }
}

