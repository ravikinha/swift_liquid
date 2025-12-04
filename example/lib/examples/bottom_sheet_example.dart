import 'package:flutter/material.dart';
import 'package:swift_liquid/swift_liquid.dart';

class BottomSheetExample extends StatelessWidget {
  const BottomSheetExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bottom Sheets'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const Text(
            'Bottom Sheet Examples',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            'iOS-style modals with spring animations and drag-to-dismiss',
            style: TextStyle(
              fontSize: 14,
              color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
            ),
          ),
          const SizedBox(height: 32),
          _buildButton(
            context,
            'Basic Bottom Sheet',
            'Simple bottom sheet with default settings',
            Colors.blue,
            () => _showBasicSheet(context),
          ),
          const SizedBox(height: 16),
          _buildButton(
            context,
            'Custom Styled Sheet',
            'Custom colors and border radius',
            Colors.green,
            () => _showCustomSheet(context),
          ),
          const SizedBox(height: 16),
          _buildButton(
            context,
            'Sheet with Content',
            'Sheet with scrollable content',
            Colors.orange,
            () => _showContentSheet(context),
          ),
          const SizedBox(height: 16),
          _buildButton(
            context,
            'Sheet with Callback',
            'Track when sheet is dismissed',
            Colors.purple,
            () => _showSheetWithCallback(context),
          ),
          const SizedBox(height: 16),
          _buildButton(
            context,
            'No Drag Sheet',
            'Sheet without drag-to-dismiss',
            Colors.red,
            () => _showNoDragSheet(context),
          ),
        ],
      ),
    );
  }

  Widget _buildButton(
    BuildContext context,
    String title,
    String subtitle,
    Color color,
    VoidCallback onTap,
  ) {
    return SGestureDetector(
      onPressed: onTap,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showBasicSheet(BuildContext context) {
    showSModalBottomSheet(
      context: context,
      child: const _SheetContent(
        title: 'Basic Bottom Sheet',
        description: 'This is a basic bottom sheet with default settings.',
      ),
    );
  }

  void _showCustomSheet(BuildContext context) {
    showSModalBottomSheet(
      context: context,
      backgroundColor: Colors.green.shade50,
      barrierColor: Colors.black.withOpacity(0.4),
      borderRadius: 30,
      child: const _SheetContent(
        title: 'Custom Styled Sheet',
        description: 'This sheet has custom colors and border radius.',
      ),
    );
  }

  void _showContentSheet(BuildContext context) {
    showSModalBottomSheet(
      context: context,
      child: _ScrollableSheetContent(),
    );
  }

  void _showSheetWithCallback(BuildContext context) {
    final controller = showSModalBottomSheet(
      context: context,
      child: const _SheetContent(
        title: 'Sheet with Callback',
        description: 'This sheet will show a message when dismissed.',
      ),
    );

    controller.whenComplete(() {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Sheet dismissed!')),
        );
      }
    });
  }

  void _showNoDragSheet(BuildContext context) {
    showSModalBottomSheet(
      context: context,
      enableDrag: false,
      child: const _SheetContent(
        title: 'No Drag Sheet',
        description: 'This sheet cannot be dragged to dismiss. Tap outside to close.',
      ),
    );
  }
}

class _SheetContent extends StatelessWidget {
  final String title;
  final String description;

  const _SheetContent({
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            description,
            style: TextStyle(
              fontSize: 16,
              color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
            ),
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('Close'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ScrollableSheetContent extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Scrollable Content',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 400,
            child: ListView.builder(
              itemCount: 20,
              itemBuilder: (context, index) {
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.blue.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    'Item ${index + 1}',
                    style: const TextStyle(fontSize: 16),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

