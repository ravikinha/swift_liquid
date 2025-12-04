import 'package:flutter/material.dart';
import 'package:swift_liquid/swift_liquid.dart';

class ContainerExample extends StatelessWidget {
  const ContainerExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SContainer Examples'),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.blue.shade300,
              Colors.purple.shade300,
              Colors.pink.shade300,
            ],
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'SContainer Examples',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
              ),
              const SizedBox(height: 8),
              const Text(
                'Glass-type containers with built-in radius and backdrop blur',
                style: TextStyle(fontSize: 14, color: Colors.white70),
              ),
              const SizedBox(height: 32),
              _buildExample(
                context,
                'Basic Glass Container',
                'Simple glass container with default settings',
                SContainer(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Glass Container',
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 8),
                      Text('This is a glass-type container with backdrop blur effect.'),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              _buildExample(
                context,
                'Custom Border Radius',
                'Container with custom border radius',
                SContainer(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  borderRadius: 30.0,
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Rounded Glass',
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 8),
                      Text('Custom border radius: 30.0'),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              _buildExample(
                context,
                'Custom Color',
                'Glass container with custom color',
                SContainer(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  color: Colors.blue.withAlpha(150),
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Colored Glass',
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
                      ),
                      SizedBox(height: 8),
                      Text('Custom blue glass color', style: TextStyle(color: Colors.white)),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              _buildExample(
                context,
                'With Border',
                'Glass container with border',
                SContainer(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  border: Border.all(color: Colors.white.withOpacity(0.3), width: 2),
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Bordered Glass',
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 8),
                      Text('Glass container with white border'),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              _buildExample(
                context,
                'Without Blur',
                'Container without backdrop blur',
                SContainer(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  enableBlur: false,
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'No Blur',
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 8),
                      Text('Semi-transparent but no blur effect'),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              _buildExample(
                context,
                'Custom Blur',
                'Container with custom blur intensity',
                SContainer(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  blurSigma: 10.0,
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Strong Blur',
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 8),
                      Text('Higher blur intensity (sigma: 10.0)'),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              _buildExample(
                context,
                'Fixed Size',
                'Glass container with fixed dimensions',
                SContainer(
                  width: 200,
                  height: 200,
                  alignment: Alignment.center,
                  child: const Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.star, size: 48, color: Colors.amber),
                      SizedBox(height: 8),
                      Text(
                        '200x200',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              _buildExample(
                context,
                'With Margin',
                'Glass container with margin',
                SContainer(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  margin: const EdgeInsets.symmetric(horizontal: 16),
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'With Margin',
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 8),
                      Text('Container with horizontal margin'),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              _buildExample(
                context,
                'Nested Containers',
                'Glass containers inside glass containers',
                SContainer(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Nested Glass',
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 16),
                      SContainer(
                        padding: const EdgeInsets.all(16),
                        child: const Text('Inner glass container'),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              _buildExample(
                context,
                'All Container Properties',
                'Supports all Container properties',
                SContainer(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  alignment: Alignment.centerLeft,
                  constraints: const BoxConstraints(minHeight: 100),
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Full Featured',
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 8),
                      Text('Supports alignment, constraints, transform, etc.'),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              _buildExample(
                context,
                'Intrinsic Sizing',
                'Container sizes based on content (no width/height)',
                SContainer(
                  padding: const EdgeInsets.all(16),
                  child: const Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Auto-Sized',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 8),
                      Text('This container sizes based on its content'),
                      SizedBox(height: 8),
                      Text('No width or height specified'),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              _buildExample(
                context,
                'Intrinsic Width Only',
                'Width based on content, fixed height',
                SContainer(
                  height: 100,
                  padding: const EdgeInsets.all(16),
                  alignment: Alignment.center,
                  child: const Text(
                    'Width fits content',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              _buildExample(
                context,
                'Intrinsic Height Only',
                'Height based on content, fixed width',
                SContainer(
                  width: 200,
                  padding: const EdgeInsets.all(16),
                  child: const Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('Fixed Width'),
                      Text('Height fits content'),
                      Text('Multiple lines'),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              _buildExample(
                context,
                'Custom Decoration Merge',
                'Glass effect merged with custom decoration',
                SContainer(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Colors.blue.withAlpha(150), Colors.purple.withAlpha(150)],
                    ),
                    // borderRadius and other glass properties will be merged
                  ),
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Merged Decoration',
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
                      ),
                      SizedBox(height: 8),
                      Text('Custom gradient + glass effect', style: TextStyle(color: Colors.white)),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              _buildExample(
                context,
                'No Glass Effect',
                'Regular container without glass effect',
                SContainer(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  enableGlassEffect: false,
                  color: Colors.blue.shade100,
                  borderRadius: 12.0,
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Regular Container',
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 8),
                      Text('No glass effect, behaves like regular Container'),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              _buildExample(
                context,
                'Performance Optimized',
                'No blur for better performance in lists',
                SContainer(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  enableBlur: false,
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'No Blur',
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 8),
                      Text('Semi-transparent but no blur (better performance)'),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildExample(BuildContext context, String title, String description, Widget child) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: Colors.white),
        ),
        const SizedBox(height: 4),
        Text(
          description,
          style: const TextStyle(fontSize: 14, color: Colors.white70),
        ),
        const SizedBox(height: 16),
        child,
      ],
    );
  }
}

