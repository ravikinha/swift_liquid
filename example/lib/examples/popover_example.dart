import 'package:flutter/material.dart';
import 'package:swift_liquid/swift_liquid.dart';

class PopoverExample extends StatefulWidget {
  const PopoverExample({super.key});

  @override
  State<PopoverExample> createState() => _PopoverExampleState();
}

class _PopoverExampleState extends State<PopoverExample> {
  final Map<String, GlobalKey> _buttonKeys = {};

  @override
  void initState() {
    super.initState();
    _buttonKeys['top'] = GlobalKey();
    _buttonKeys['center'] = GlobalKey();
    _buttonKeys['bottom'] = GlobalKey();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Popovers'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Popover Examples',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              'Anchored popovers with smart positioning',
              style: TextStyle(
                fontSize: 14,
                color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
              ),
            ),
            const SizedBox(height: 32),
            _buildButton(
              context,
              'Top Button',
              'Popover will appear below',
              Colors.blue,
              'top',
            ),
            const SizedBox(height: 200),
            _buildButton(
              context,
              'Center Button',
              'Popover will position automatically',
              Colors.green,
              'center',
            ),
            const SizedBox(height: 200),
            _buildButton(
              context,
              'Bottom Button',
              'Popover will appear above',
              Colors.orange,
              'bottom',
            ),
            const SizedBox(height: 32),
            _buildButton(
              context,
              'Custom Position',
              'Popover at specific position',
              Colors.purple,
              null,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildButton(
    BuildContext context,
    String title,
    String subtitle,
    Color color,
    String? keyName,
  ) {
    return Builder(
      key: keyName != null ? _buttonKeys[keyName] : null,
      builder: (context) => SGestureDetector(
        onPressed: () => _showPopover(context, keyName),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(12),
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
      ),
    );
  }

  void _showPopover(BuildContext context, String? keyName) {
    if (keyName != null && _buttonKeys[keyName]?.currentContext != null) {
      final buttonContext = _buttonKeys[keyName]!.currentContext!;
      final RenderBox? renderBox = buttonContext.findRenderObject() as RenderBox?;
      if (renderBox != null) {
        final position = renderBox.localToGlobal(Offset.zero);
        showSPopover(
          context: context,
          position: position,
          child: _PopoverContent(title: 'Popover from $keyName button'),
        );
      }
    } else {
      // Custom position
      final RenderBox? renderBox = context.findRenderObject() as RenderBox?;
      if (renderBox != null) {
        final position = renderBox.localToGlobal(Offset.zero);
        showSPopover(
          context: context,
          position: position,
          child: const _PopoverContent(title: 'Custom Position Popover'),
        );
      }
    }
  }
}

class _PopoverContent extends StatelessWidget {
  final String title;

  const _PopoverContent({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'This popover automatically positions itself based on available screen space.',
            style: TextStyle(
              fontSize: 14,
              color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
            ),
          ),
          const SizedBox(height: 16),
          _buildOption(context, Icons.edit, 'Edit'),
          _buildOption(context, Icons.share, 'Share'),
          _buildOption(context, Icons.delete, 'Delete', destructive: true),
        ],
      ),
    );
  }

  Widget _buildOption(
    BuildContext context,
    IconData icon,
    String text, {
    bool destructive = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(
            icon,
            size: 20,
            color: destructive ? Colors.red : Colors.black87,
          ),
          const SizedBox(width: 12),
          Text(
            text,
            style: TextStyle(
              fontSize: 16,
              color: destructive ? Colors.red : Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}

