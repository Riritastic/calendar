import 'package:flutter/material.dart';

// Universal imports for your application architecture
import 'calendar_page.dart';
import 'home_page.dart';
import 'list_page.dart';
import 'settings_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Agenda x',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF5F7FB),
        primaryColor: Colors.blueAccent,
      ),
      // Set the root workspace to run inside our shell coordinator
      home: const MainNavigationShell(),
      
      // Declarative route registration to provide fallback routes if required
      routes: {
        '/home': (context) => const HomePage(),
        '/calendar': (context) => const CalendarPage(),
        '/list': (context) => const ListPage(),
        '/settings': (context) => const SettingsPage(),
      },
    );
  }
}

class MainNavigationShell extends StatefulWidget {
  const MainNavigationShell({super.key});

  @override
  State<MainNavigationShell> createState() => _MainNavigationShellState();
}

class _MainNavigationShellState extends State<MainNavigationShell> {
  // Index 1 enforces that the application targets the 'Home' screen on init
  int _selectedIndex = 1;

  // The collection of layout shells navigated via tabs
  final List<Widget> _pages = [
    const CalendarPage(), 
    const HomePage(),     
    const ListPage(),     
  ];

  @override
  Widget build(BuildContext context) {
    // Media breakpoint validation for automatic adaptive layouts
    bool isDesktop = MediaQuery.of(context).size.width >= 600;

    return Scaffold(
      body: Row(
        children: [
          // DESKTOP SYSTEM: Persistent Side Navigation Rail Module
          if (isDesktop)
            NavigationRail(
              backgroundColor: Colors.white,
              elevation: 3,
              selectedIndex: _selectedIndex,
              onDestinationSelected: (int index) {
                setState(() {
                  _selectedIndex = index;
                });
              },
              labelType: NavigationRailLabelType.all,
              selectedIconTheme: const IconThemeData(color: Colors.blueAccent, size: 28),
              unselectedIconTheme: const IconThemeData(color: Colors.grey),
              selectedLabelTextStyle: const TextStyle(
                color: Colors.blueAccent,
                fontWeight: FontWeight.bold,
              ),
              destinations: const [
                NavigationRailDestination(
                  icon: Icon(Icons.calendar_month_outlined),
                  selectedIcon: Icon(Icons.calendar_month),
                  label: Text('Calendar'),
                ),
                NavigationRailDestination(
                  icon: Icon(Icons.home_outlined),
                  selectedIcon: Icon(Icons.home),
                  label: Text('Home'),
                ),
                NavigationRailDestination(
                  icon: Icon(Icons.format_list_bulleted_outlined),
                  selectedIcon: Icon(Icons.format_list_bulleted),
                  label: Text('List'),
                ),
              ],
            ),
          
          // Primary View Panel Workspace Display Area
          Expanded(
            child: _pages[_selectedIndex],
          ),
        ],
      ),
      
      // MOBILE SYSTEM: Standard Bottom Tab Bar Matrix Panel
      bottomNavigationBar: isDesktop
          ? null
          : Container(
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, -2),
                  )
                ],
              ),
              child: BottomNavigationBar(
                currentIndex: _selectedIndex,
                backgroundColor: Colors.white,
                selectedItemColor: Colors.blueAccent,
                unselectedItemColor: Colors.grey,
                selectedLabelStyle: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
                unselectedLabelStyle: const TextStyle(
                  fontWeight: FontWeight.normal,
                  fontSize: 12,
                ),
                onTap: (index) {
                  setState(() {
                    _selectedIndex = index;
                  });
                },
                items: const [
                  BottomNavigationBarItem(
                    icon: Padding(
                      padding: EdgeInsets.only(bottom: 4),
                      child: Icon(Icons.calendar_month),
                    ),
                    label: 'Calendar',
                  ),
                  BottomNavigationBarItem(
                    icon: Padding(
                      padding: EdgeInsets.only(bottom: 4),
                      child: Icon(Icons.home),
                    ),
                    label: 'Home',
                  ),
                  BottomNavigationBarItem(
                    icon: Padding(
                      padding: EdgeInsets.only(bottom: 4),
                      child: Icon(Icons.list_alt),
                    ),
                    label: 'List',
                  ),
                ],
              ),
            ),
    );
  }
}