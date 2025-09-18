import 'package:flutter/material.dart';
import 'package:learn_mate/screens/lessons_screen.dart';
import 'package:learn_mate/screens/quizzes_list_screen.dart';
import 'package:learn_mate/screens/chatbot_screen.dart';
import 'package:learn_mate/screens/gamification_screen.dart';
import 'package:learn_mate/screens/notes_screen.dart';
import 'package:learn_mate/screens/bookmarked_lessons_screen.dart';

class HomeScreen extends StatefulWidget {
  final Function(bool) onThemeToggle;
  final bool isDarkMode;

  const HomeScreen({
    super.key,
    required this.onThemeToggle,
    required this.isDarkMode,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  final List<String> _titles = [
    "Lessons",
    "Quizzes",
    "Chatbot",
    "Gamification",
  ];

  late final List<Widget> _screens;

  @override
  void initState() {
    super.initState();
    _screens = const [
      LessonsScreen(),
      QuizzesListScreen(),
      ChatbotScreen(),
      GamificationScreen(),
    ];
  }

  void _onNavTap(int index) {
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_titles[_selectedIndex]),
      ),

      // ✅ Drawer Added
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    backgroundColor: Colors.white,
                    radius: 28,
                    child: Icon(Icons.school, size: 32, color: Colors.deepPurple),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    "LeanMate",
                    style: TextStyle(
                      fontSize: 20,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Text(
                    "Smart Learning App",
                    style: TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),

            ListTile(
              leading: const Icon(Icons.menu_book),
              title: const Text("Lessons"),
              onTap: () {
                Navigator.pop(context);
                _onNavTap(0);
              },
            ),
            ListTile(
              leading: const Icon(Icons.quiz),
              title: const Text("Quizzes"),
              onTap: () {
                Navigator.pop(context);
                _onNavTap(1);
              },
            ),
            ListTile(
              leading: const Icon(Icons.chat),
              title: const Text("Chatbot"),
              onTap: () {
                Navigator.pop(context);
                _onNavTap(2);
              },
            ),
            ListTile(
              leading: const Icon(Icons.emoji_events),
              title: const Text("Gamification"),
              onTap: () {
                Navigator.pop(context);
                _onNavTap(3);
              },
            ),
            const Divider(),

            ListTile(
              leading: const Icon(Icons.note_alt_outlined),
              title: const Text("Your Notes"),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const NotesScreen()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.star_border),
              title: const Text("Bookmarked Lessons"),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const BookmarkedLessonsScreen()),
                );
              },
            ),
            const Divider(),

            SwitchListTile(
              secondary: const Icon(Icons.brightness_6),
              title: const Text("Dark Mode"),
              value: widget.isDarkMode,
              onChanged: (val) {
                widget.onThemeToggle(val);
                Navigator.pop(context);
              },
            ),

            ListTile(
              leading: const Icon(Icons.info_outline),
              title: const Text("About"),
              onTap: () {
                showAboutDialog(
                  context: context,
                  applicationName: "LeanMate",
                  applicationVersion: "1.0.0",
                  applicationLegalese: "© 2025 LeanMate",
                );
              },
            ),
          ],
        ),
      ),

      body: _screens[_selectedIndex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onNavTap,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.menu_book), label: "Lessons"),
          BottomNavigationBarItem(icon: Icon(Icons.quiz), label: "Quizzes"),
          BottomNavigationBarItem(icon: Icon(Icons.chat), label: "Chatbot"),
          BottomNavigationBarItem(icon: Icon(Icons.emoji_events), label: "Gamify"),
        ],
      ),
    );
  }
}
