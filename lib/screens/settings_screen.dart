import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _isDarkMode = false;

  @override
  void initState() {
    super.initState();
    _loadThemePreference();
  }

  Future<void> _loadThemePreference() async {
    final prefs = await SharedPreferences.getInstance();
    final isDark = prefs.getBool("dark_mode") ?? false;
    setState(() {
      _isDarkMode = isDark;
    });
  }

  Future<void> _toggleTheme(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool("dark_mode", value);
    setState(() {
      _isDarkMode = value;
    });

    // Notify MaterialApp to change theme
    final brightness = value ? Brightness.dark : Brightness.light;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final context = this.context;
      final root = context.findAncestorStateOfType<_InheritedThemeState>();
      if (root != null) {
        root.changeTheme(brightness);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Settings")),
      body: ListView(
        children: [
          SwitchListTile(
            title: const Text("Dark Mode"),
            value: _isDarkMode,
            onChanged: _toggleTheme,
            secondary: const Icon(Icons.dark_mode),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.info),
            title: const Text("About App"),
            subtitle: const Text("LeanMate v1.0"),
            onTap: () {
              showAboutDialog(
                context: context,
                applicationName: "LeanMate",
                applicationVersion: "1.0",
                applicationLegalese: "© 2025 LeanMate",
              );
            },
          ),
        ],
      ),
    );
  }
}
