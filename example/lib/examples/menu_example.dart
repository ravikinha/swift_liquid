import 'package:flutter/material.dart';
import 'package:swift_liquid/swift_liquid.dart';

class MenuExample extends StatelessWidget {
  const MenuExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Menus'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const Text(
            'Menu Examples',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            'Interactive menu popovers with smooth highlighting',
            style: TextStyle(
              fontSize: 14,
              color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
            ),
          ),
          const SizedBox(height: 32),
          _buildMenuButton(
            context,
            'Basic Menu',
            'Simple menu with options',
            Colors.blue,
            (position) => _showBasicMenu(context, position),
          ),
          const SizedBox(height: 16),
          _buildMenuButton(
            context,
            'Menu with Icons',
            'Menu items with icons',
            Colors.green,
            (position) => _showMenuWithIcons(context, position),
          ),
          const SizedBox(height: 16),
          _buildMenuButton(
            context,
            'Menu with Destructive',
            'Menu with destructive action',
            Colors.red,
            (position) => _showMenuWithDestructive(context, position),
          ),
          const SizedBox(height: 16),
          _buildMenuButton(
            context,
            'Menu with Selection',
            'Menu with selected state',
            Colors.purple,
            (position) => _showMenuWithSelection(context, position),
          ),
          const SizedBox(height: 32),
          const Text(
            'Menu Button Widget',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          _buildMenuButtonWidget(context),
        ],
      ),
    );
  }

  Widget _buildMenuButton(
    BuildContext context,
    String title,
    String subtitle,
    Color color,
    void Function(Offset?) onTap,
  ) {
    return Builder(
      builder: (buttonContext) => SGestureDetector(
        onPressed: () {
          // Calculate button position for menu
          final RenderBox? renderBox = buttonContext.findRenderObject() as RenderBox?;
          if (renderBox != null) {
            // Get the top-left corner of the button
            final position = renderBox.localToGlobal(Offset.zero);
            final size = renderBox.size;
            // Pass the button's position and size info
            // The popover will calculate the center and position itself
            onTap(position);
          } else {
            onTap(null);
          }
        },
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
      ),
    );
  }

  Widget _buildMenuButtonWidget(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Theme.of(context).colorScheme.outline.withOpacity(0.2),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'LiquiMenuButton',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          const Text(
            'Use LiquiMenuButton to wrap any widget and show a menu when tapped.',
            style: TextStyle(fontSize: 14),
          ),
          const SizedBox(height: 16),
          Center(
            child: SPopupMenuButton(
              items: [
                SPopupMenuItem(
                  title: 'Edit',
                  icon: Icons.edit,
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Edit tapped')),
                    );
                  },
                ),
                SPopupMenuItem(
                  title: 'Share',
                  icon: Icons.share,
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Share tapped')),
                    );
                  },
                ),
                SPopupMenuItem(
                  title: 'Delete',
                  icon: Icons.delete,
                  destructive: true,
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Delete tapped')),
                    );
                  },
                ),
              ],
              builder: (context, showMenu) => SGestureDetector(
                onPressed: showMenu,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  decoration: BoxDecoration(
                    color: Colors.blue,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.more_vert, color: Colors.white),
                      SizedBox(width: 8),
                      Text(
                        'Show Menu',
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showBasicMenu(BuildContext context, Offset? position) {
    showSMenu(
      context: context,
      position: position,
      items: [
        SPopupMenuItem(
          title: 'Option 1',
          onTap: () {
            Navigator.of(context).pop();
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Option 1 selected')),
            );
          },
        ),
        SPopupMenuItem(
          title: 'Option 2',
          onTap: () {
            Navigator.of(context).pop();
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Option 2 selected')),
            );
          },
        ),
        SPopupMenuItem(
          title: 'Option 3',
          onTap: () {
            Navigator.of(context).pop();
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Option 3 selected')),
            );
          },
        ),
      ],
    );
  }

  void _showMenuWithIcons(BuildContext context, Offset? position) {
    showSMenu(
      context: context,
      position: position,
      items: [
        SPopupMenuItem(
          title: 'Edit',
          icon: Icons.edit,
          onTap: () {
            Navigator.of(context).pop();
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Edit selected')),
            );
          },
        ),
        SPopupMenuItem(
          title: 'Share',
          icon: Icons.share,
          onTap: () {
            Navigator.of(context).pop();
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Share selected')),
            );
          },
        ),
        SPopupMenuItem(
          title: 'Copy',
          icon: Icons.copy,
          onTap: () {
            Navigator.of(context).pop();
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Copy selected')),
            );
          },
        ),
      ],
    );
  }

  void _showMenuWithDestructive(BuildContext context, Offset? position) {
    showSMenu(
      context: context,
      position: position,
      items: [
        SPopupMenuItem(
          title: 'Edit',
          icon: Icons.edit,
          onTap: () {
            Navigator.of(context).pop();
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Edit selected')),
            );
          },
        ),
        SPopupMenuItem(
          title: 'Share',
          icon: Icons.share,
          onTap: () {
            Navigator.of(context).pop();
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Share selected')),
            );
          },
        ),
        SPopupMenuItem(
          title: 'Delete',
          icon: Icons.delete,
          destructive: true,
          onTap: () {
            Navigator.of(context).pop();
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Delete selected')),
            );
          },
        ),
      ],
    );
  }

  void _showMenuWithSelection(BuildContext context, Offset? position) {
    showSMenu(
      context: context,
      position: position,
      items: [
        SPopupMenuItem(
          title: 'Option 1',
          selected: true,
          onTap: () {
            Navigator.of(context).pop();
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Option 1 selected')),
            );
          },
        ),
        SPopupMenuItem(
          title: 'Option 2',
          onTap: () {
            Navigator.of(context).pop();
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Option 2 selected')),
            );
          },
        ),
        SPopupMenuItem(
          title: 'Option 3',
          onTap: () {
            Navigator.of(context).pop();
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Option 3 selected')),
            );
          },
        ),
      ],
    );
  }
}

