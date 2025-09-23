import 'package:flutter/material.dart';
import '../main.dart'; // 👈 import main.dart to access TomatoApp.of(context)

class SettingsPage extends StatefulWidget {
  final Function(bool)? toggleTheme;
  final bool? isDarkMode;

  const SettingsPage({super.key, this.toggleTheme, this.isDarkMode});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  late bool _isDarkMode;
  bool _notificationsEnabled = true;
  double _fontSize = 16.0;

  @override
  void initState() {
    super.initState();
    _isDarkMode = widget.isDarkMode ?? false;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('সেটিংস')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SwitchListTile(
              title: const Text('ডার্ক মোড'),
              value: _isDarkMode,
              onChanged: (val) {
                setState(() {
                  _isDarkMode = val;
                  // 👇 Tell TomatoApp to switch theme
                  TomatoApp.of(context)?.toggleTheme(val);
                  if (widget.toggleTheme != null) {
                    widget.toggleTheme!(val);
                  }
                });
              },
              secondary: const Icon(Icons.dark_mode),
            ),
            SwitchListTile(
              title: const Text('বিজ্ঞপ্তি চালু করুন'),
              value: _notificationsEnabled,
              onChanged: (val) {
                setState(() {
                  _notificationsEnabled = val;
                });
              },
              secondary: const Icon(Icons.notifications),
            ),
            const SizedBox(height: 20),
            const Text('ফন্ট সাইজ', style: TextStyle(fontWeight: FontWeight.bold)),
            Slider(
              value: _fontSize,
              min: 12,
              max: 24,
              divisions: 6,
              label: _fontSize.toStringAsFixed(0),
              onChanged: (val) {
                setState(() {
                  _fontSize = val;
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}
