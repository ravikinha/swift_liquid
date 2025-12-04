import 'package:flutter/material.dart';
import 'package:swift_liquid/swift_liquid.dart';

class AccessibilityExample extends StatefulWidget {
  const AccessibilityExample({super.key});

  @override
  State<AccessibilityExample> createState() => _AccessibilityExampleState();
}

class _AccessibilityExampleState extends State<AccessibilityExample> {
  bool _isChecked = false;
  bool _isToggled = false;
  double _sliderValue = 50.0;
  final TextEditingController _textController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final FocusNode _emailFocusNode = FocusNode();
  final FocusNode _nameFocusNode = FocusNode();
  final FocusNode _formEmailFocusNode = FocusNode();
  int _counter = 0;
  
  @override
  void initState() {
    super.initState();
    // Make text fields read-only when unfocused
    _emailFocusNode.addListener(() {
      setState(() {});
    });
    _nameFocusNode.addListener(() {
      setState(() {});
    });
    _formEmailFocusNode.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _textController.dispose();
    _nameController.dispose();
    _emailController.dispose();
    _emailFocusNode.dispose();
    _nameFocusNode.dispose();
    _formEmailFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Accessibility Examples'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Accessibility Examples',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'Demonstrating all accessibility features for screen readers and assistive technologies',
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),
            const SizedBox(height: 32),

            // 1. Enhanced wrap() method examples
            _buildSection(
              '1. Enhanced wrap() Method',
              [
                _buildExample(
                  'Basic Wrap with Liquid Animation',
                  'Simple semantic label with liquid tap effects',
                  SAccessibility.wrap(
                    label: 'User profile card',
                    hint: 'Double tap to view profile',
                    child: SContainer(
                      padding: const EdgeInsets.all(16),
                      child: const Row(
                        children: [
                          Icon(Icons.person, size: 40),
                          SizedBox(width: 16),
                          Text('John Doe'),
                        ],
                      ),
                    ),
                  ).sGestureDetector(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Profile tapped')),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 16),
                _buildExample(
                  'Container Semantics with Liquid',
                  'Container with semantic grouping and liquid effects',
                  SAccessibility.wrap(
                    label: 'Settings section',
                    container: true,
                    child: SContainer(
                      padding: const EdgeInsets.all(16),
                      child: const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Settings', style: TextStyle(fontWeight: FontWeight.bold)),
                          Text('Configure your preferences'),
                        ],
                      ),
                    ),
                  ).sGestureDetector(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Settings section tapped')),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 16),
                _buildExample(
                  'Selected State with Liquid',
                  'Item with selected state and liquid animation',
                  SAccessibility.wrap(
                    label: 'Option 1',
                    selected: true,
                    hint: 'Currently selected',
                    child: SContainer(
                      padding: const EdgeInsets.all(16),
                      color: Colors.blue.withAlpha(100),
                      child: const Row(
                        children: [
                          Icon(Icons.check_circle, color: Colors.blue),
                          SizedBox(width: 8),
                          Text('Selected Option'),
                        ],
                      ),
                    ),
                  ).sGestureDetector(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Selected option tapped')),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 16),
                _buildExample(
                  'With Tooltip and Liquid',
                  'Widget with tooltip support and liquid animation',
                  SAccessibility.wrap(
                    label: 'Info button',
                    tooltip: 'Tap to see more information',
                    button: true,
                    child: SContainer(
                      padding: const EdgeInsets.all(16),
                      child: const Icon(Icons.info),
                    ),
                  ).sGestureDetector(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Info button tapped')),
                      );
                    },
                  ),
                ),
              ],
            ),

            const SizedBox(height: 32),

            // 2. Specialized helper methods
            _buildSection(
              '2. Specialized Helper Methods',
              [
                _buildExample(
                  'Text Field with Liquid Animation',
                  'Tap to edit, leave to make read-only',
                  TextField(
                    controller: _textController,
                    focusNode: _emailFocusNode,
                    readOnly: !_emailFocusNode.hasFocus,
                    decoration: InputDecoration(
                      labelText: 'Email',
                      hintText: _emailFocusNode.hasFocus ? 'Enter email' : 'Tap to edit',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      filled: true,
                      fillColor: _emailFocusNode.hasFocus 
                          ? Colors.white 
                          : Colors.grey.shade100,
                    ),
                    onChanged: (value) {
                      setState(() {});
                    },
                    onTap: () {
                      if (!_emailFocusNode.hasFocus) {
                        _emailFocusNode.requestFocus();
                      }
                    },
                  ).sGestureDetector(
                    onPressed: () {
                      // Focus the text field when tapped
                      if (!_emailFocusNode.hasFocus) {
                        _emailFocusNode.requestFocus();
                      }
                    },
                  ),
                ),
                const SizedBox(height: 16),
                _buildExample(
                  'Image',
                  'Image with alternative text',
                  SAccessibility.image(
                    label: 'Company logo showing a stylized letter S',
                    hint: 'Company branding',
                    child: Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        color: Colors.blue,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(Icons.image, size: 50, color: Colors.white),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                _buildExample(
                  'Link with Liquid Animation',
                  'Accessible link with liquid tap effects',
                  SAccessibility.link(
                    label: 'Learn more about accessibility',
                    hint: 'Opens in browser',
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Link tapped')),
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      child: const Text(
                        'Learn More',
                        style: TextStyle(
                          color: Colors.blue,
                          decoration: TextDecoration.underline,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ).sGestureDetector(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Link tapped')),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 16),
                _buildExample(
                  'Checkbox',
                  'Accessible checkbox',
                  SAccessibility.checkbox(
                    label: 'Accept terms and conditions',
                    checked: _isChecked,
                    hint: 'Required to continue',
                    onTap: () {
                      setState(() {
                        _isChecked = !_isChecked;
                      });
                      SAccessibility.announce(
                        context,
                        _isChecked ? 'Terms accepted' : 'Terms not accepted',
                      );
                    },
                    child: Checkbox(
                      value: _isChecked,
                      onChanged: (value) {
                        setState(() {
                          _isChecked = value ?? false;
                        });
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                _buildExample(
                  'Toggle/Switch',
                  'Accessible switch',
                  SAccessibility.toggle(
                    label: 'Enable notifications',
                    toggled: _isToggled,
                    hint: 'Toggle to enable or disable notifications',
                    onTap: () {
                      setState(() {
                        _isToggled = !_isToggled;
                      });
                      SAccessibility.announce(
                        context,
                        _isToggled ? 'Notifications enabled' : 'Notifications disabled',
                      );
                    },
                    child: Switch(
                      value: _isToggled,
                      onChanged: (value) {
                        setState(() {
                          _isToggled = value;
                        });
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                _buildExample(
                  'Slider',
                  'Accessible slider',
                  SAccessibility.slider(
                    label: 'Volume control',
                    value: '${_sliderValue.toInt()}%',
                    hint: 'Adjust volume level',
                    child: Column(
                      children: [
                        Slider(
                          value: _sliderValue,
                          min: 0,
                          max: 100,
                          divisions: 10,
                          label: '${_sliderValue.toInt()}%',
                          onChanged: (value) {
                            setState(() {
                              _sliderValue = value;
                            });
                          },
                        ),
                        Text('Volume: ${_sliderValue.toInt()}%'),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                _buildExample(
                  'Header (Level 1)',
                  'Main section header',
                  SAccessibility.header(
                    label: 'Main Title',
                    level: 1,
                    child: const Text(
                      'Main Title',
                      style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                _buildExample(
                  'Header (Level 2)',
                  'Subsection header',
                  SAccessibility.header(
                    label: 'Subsection',
                    level: 2,
                    child: const Text(
                      'Subsection',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 32),

            // 3. Button helper
            _buildSection(
              '3. Button Helper',
              [
                _buildExample(
                  'Accessible Button',
                  'Button with proper semantics',
                  SAccessibility.button(
                    label: 'Save changes',
                    hint: 'Saves all current changes',
                    tooltip: 'Click to save',
                    onPressed: () {
                      SAccessibility.announce(context, 'Changes saved successfully');
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Changes saved')),
                      );
                    },
                    child: ElevatedButton.icon(
                      onPressed: () {
                        SAccessibility.announce(context, 'Changes saved successfully');
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Changes saved')),
                        );
                      },
                      icon: const Icon(Icons.save),
                      label: const Text('Save'),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                _buildExample(
                  'Selected Button',
                  'Button with selected state',
                  SAccessibility.button(
                    label: 'Filter option',
                    hint: 'Tap to toggle filter',
                    selected: true,
                    onPressed: () {},
                    child: OutlinedButton(
                      onPressed: () {},
                      child: const Text('Active Filter'),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 32),

            // 4. Modal helper
            _buildSection(
              '4. Modal Helper',
              [
                _buildExample(
                  'Accessible Modal',
                  'Modal with proper semantics',
                  SAccessibility.modal(
                    label: 'Settings dialog',
                    dismissible: true,
                    hint: 'Double tap outside to close',
                    child: SContainer(
                      padding: const EdgeInsets.all(16),
                      child: const Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text('Modal Content', style: TextStyle(fontWeight: FontWeight.bold)),
                          Text('This is an accessible modal'),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 32),

            // 5. Screen reader utilities
            _buildSection(
              '5. Screen Reader Utilities',
              [
                _buildExample(
                  'Announce Messages',
                  'Announce state changes to screen readers',
                  Column(
                    children: [
                      ElevatedButton(
                        onPressed: () {
                          SAccessibility.announce(
                            context,
                            'Counter increased to ${++_counter}',
                          );
                          setState(() {});
                        },
                        child: const Text('Increment & Announce'),
                      ),
                      const SizedBox(height: 8),
                      Text('Counter: $_counter'),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                _buildExample(
                  'Live Region',
                  'Dynamic content that announces changes',
                  SAccessibility.liveRegion(
                    label: 'Current time',
                    value: DateTime.now().toString().substring(11, 19),
                    polite: true,
                    child: Column(
                      children: [
                        Text(
                          'Time: ${DateTime.now().toString().substring(11, 19)}',
                          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        ElevatedButton(
                          onPressed: () {
                            setState(() {});
                            SAccessibility.announce(
                              context,
                              'Time updated to ${DateTime.now().toString().substring(11, 19)}',
                            );
                          },
                          child: const Text('Update Time'),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 32),

            // 6. Combined example
            _buildSection(
              '6. Combined Example',
              [
                _buildExample(
                  'Complete Form',
                  'Accessible form with multiple elements',
                  SContainer(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SAccessibility.header(
                          label: 'Contact Form',
                          level: 1,
                          child: const Text(
                            'Contact Form',
                            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                          ),
                        ),
                        const SizedBox(height: 16),
                        TextField(
                          controller: _nameController,
                          focusNode: _nameFocusNode,
                          readOnly: !_nameFocusNode.hasFocus,
                          decoration: InputDecoration(
                            labelText: 'Name',
                            hintText: _nameFocusNode.hasFocus 
                                ? 'Enter your full name' 
                                : 'Tap to edit',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            filled: true,
                            fillColor: _nameFocusNode.hasFocus 
                                ? Colors.white 
                                : Colors.grey.shade100,
                          ),
                          onTap: () {
                            if (!_nameFocusNode.hasFocus) {
                              _nameFocusNode.requestFocus();
                            }
                          },
                        ).sGestureDetector(
                          onPressed: () {
                            if (!_nameFocusNode.hasFocus) {
                              _nameFocusNode.requestFocus();
                            }
                          },
                        ),
                        const SizedBox(height: 16),
                        TextField(
                          controller: _emailController,
                          focusNode: _formEmailFocusNode,
                          readOnly: !_formEmailFocusNode.hasFocus,
                          decoration: InputDecoration(
                            labelText: 'Email',
                            hintText: _formEmailFocusNode.hasFocus 
                                ? 'Enter your email' 
                                : 'Tap to edit',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            filled: true,
                            fillColor: _formEmailFocusNode.hasFocus 
                                ? Colors.white 
                                : Colors.grey.shade100,
                          ),
                          onTap: () {
                            if (!_formEmailFocusNode.hasFocus) {
                              _formEmailFocusNode.requestFocus();
                            }
                          },
                        ).sGestureDetector(
                          onPressed: () {
                            if (!_formEmailFocusNode.hasFocus) {
                              _formEmailFocusNode.requestFocus();
                            }
                          },
                        ),
                        const SizedBox(height: 16),
                        SAccessibility.checkbox(
                          label: 'I agree to the terms',
                          checked: _isChecked,
                          onTap: () {
                            setState(() {
                              _isChecked = !_isChecked;
                            });
                          },
                          child: Checkbox(
                            value: _isChecked,
                            onChanged: (value) {
                              setState(() {
                                _isChecked = value ?? false;
                              });
                            },
                          ),
                        ),
                        const SizedBox(height: 16),
                        SAccessibility.button(
                          label: 'Submit form',
                          hint: 'Submits the contact form',
                          onPressed: _isChecked
                              ? () {
                                  SAccessibility.announce(context, 'Form submitted successfully');
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(content: Text('Form submitted')),
                                  );
                                }
                              : null,
                          child: ElevatedButton(
                            onPressed: _isChecked
                                ? () {
                                    SAccessibility.announce(context, 'Form submitted successfully');
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(content: Text('Form submitted')),
                                    );
                                  }
                                : null,
                            child: const Text('Submit'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(String title, List<Widget> children) {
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

  Widget _buildExample(String title, String description, Widget child) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 4),
        Text(
          description,
          style: const TextStyle(fontSize: 14, color: Colors.grey),
        ),
        const SizedBox(height: 8),
        child,
      ],
    );
  }
}

