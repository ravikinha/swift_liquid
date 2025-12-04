import 'package:flutter/material.dart';
import 'package:swift_liquid/swift_liquid.dart';

class ButtonsExample extends StatelessWidget {
  const ButtonsExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Buttons'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Button Examples',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              'Pre-built liquid buttons with iOS-style interactions',
              style: TextStyle(
                fontSize: 14,
                color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
              ),
            ),
            const SizedBox(height: 32),
            _buildSection(
              context,
              'Circle Buttons',
              [
                _buildExample(
                  context,
                  'Small Circle Button',
                  SIconButton(
                    icon: Icons.favorite,
                    size: 32,
                    onPressed: () => _showMessage(context, 'Favorite tapped'),
                  ),
                ),
                _buildExample(
                  context,
                  'Medium Circle Button',
                  SIconButton(
                    icon: Icons.share,
                    size: 48,
                    onPressed: () => _showMessage(context, 'Share tapped'),
                  ),
                ),
                _buildExample(
                  context,
                  'Large Circle Button',
                  SIconButton(
                    icon: Icons.star,
                    size: 64,
                    onPressed: () => _showMessage(context, 'Star tapped'),
                  ),
                ),
                _buildExample(
                  context,
                  'Dark Circle Button',
                  SIconButton(
                    icon: Icons.settings,
                    size: 48,
                    dark: true,
                    backgroundColor: Colors.black,
                    onPressed: () => _showMessage(context, 'Settings tapped'),
                  ),
                ),
                _buildExample(
                  context,
                  'Custom Color',
                  SIconButton(
                    icon: Icons.palette,
                    size: 48,
                    backgroundColor: Colors.purple,
                    onPressed: () => _showMessage(context, 'Palette tapped'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),
            _buildSection(
              context,
              'Circle Button Group',
              [
                _buildExample(
                  context,
                  'Horizontal Group',
                  SButtonGroup(
                    buttons: [
                      SIconButton(
                        icon: Icons.edit,
                        onPressed: () => _showMessage(context, 'Edit'),
                      ),
                      SIconButton(
                        icon: Icons.share,
                        onPressed: () => _showMessage(context, 'Share'),
                      ),
                      SIconButton(
                        icon: Icons.delete,
                        onPressed: () => _showMessage(context, 'Delete'),
                      ),
                    ],
                  ),
                ),
                _buildExample(
                  context,
                  'Group with Background',
                  SButtonGroup(
                    backgroundColor: Colors.blue.shade50,
                    buttons: [
                      SIconButton(
                        icon: Icons.favorite,
                        onPressed: () => _showMessage(context, 'Favorite'),
                      ),
                      SIconButton(
                        icon: Icons.bookmark,
                        onPressed: () => _showMessage(context, 'Bookmark'),
                      ),
                      SIconButton(
                        icon: Icons.star,
                        onPressed: () => _showMessage(context, 'Star'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),
            _buildSection(
              context,
              'Close Button',
              [
                _buildExample(
                  context,
                  'Small Close Button',
                  SCloseButton(
                    size: 32,
                    onPressed: () => _showMessage(context, 'Close tapped'),
                  ),
                ),
                _buildExample(
                  context,
                  'Medium Close Button',
                  SCloseButton(
                    size: 48,
                    onPressed: () => _showMessage(context, 'Close tapped'),
                  ),
                ),
                _buildExample(
                  context,
                  'Large Close Button',
                  SCloseButton(
                    size: 64,
                    onPressed: () => _showMessage(context, 'Close tapped'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),
            _buildSection(
              context,
              'Usage in App Bar',
              [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surface,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: Theme.of(context).colorScheme.outline.withOpacity(0.2),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'App Bar Example',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      SButtonGroup(
                        buttons: [
                          SIconButton(
                            icon: Icons.search,
                            onPressed: () => _showMessage(context, 'Search'),
                          ),
                          SIconButton(
                            icon: Icons.more_vert,
                            onPressed: () => _showMessage(context, 'More'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(BuildContext context, String title, List<Widget> children) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        ...children,
      ],
    );
  }

  Widget _buildExample(BuildContext context, String description, Widget child) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Theme.of(context).colorScheme.outline.withOpacity(0.2),
        ),
      ),
      child: Column(
        children: [
          Text(
            description,
            style: TextStyle(
              fontSize: 14,
              color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
            ),
          ),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }

  void _showMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }
}

