import 'package:flutter/material.dart';
import 'models/lecture.dart';
import 'theme/app_theme.dart';
import 'widgets/sidebar.dart';
import 'screens/dashboard_screen.dart';
import 'screens/lectures_screen.dart';
import 'screens/upload_screen.dart';
import 'screens/notes_screen.dart';
import 'screens/search_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/lecture_result_screen.dart';

void main() => runApp(const SmartLectureApp());

class SmartLectureApp extends StatelessWidget {
  const SmartLectureApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Smart Lecture Assistant',
      theme: AppTheme.dark(),
      home: const AppShell(),
    );
  }
}

class AppShell extends StatefulWidget {
  const AppShell({super.key});
  @override State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  SidebarItem selected = SidebarItem.dashboard;
  Lecture? opened;

  void openLecture(Lecture lecture) => setState(() { opened = lecture; selected = SidebarItem.lectures; });
  void closeLecture() => setState(() => opened = null);

  Widget content() {
    if (opened != null) return LectureResultScreen(lecture: opened!, onBack: closeLecture);
    switch (selected) {
      case SidebarItem.dashboard: return DashboardScreen(onOpen: openLecture);
      case SidebarItem.lectures: return LecturesScreen(onOpen: openLecture);
      case SidebarItem.upload: return const UploadScreen();
      case SidebarItem.notes: return const NotesScreen();
      case SidebarItem.search: return const SearchScreen();
      case SidebarItem.settings: return const SettingsScreen();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          Expanded(child: content()),
          AppSidebar(selected: selected, onSelect: (item) => setState(() { selected = item; opened = null; })),
        ],
      ),
    );
  }
}
