
import 'package:flutter/material.dart';

import '../screens/home_screen.dart';
import '../screens/events_screen.dart';
import '../screens/add_event_screen.dart';
import '../theme/app_theme.dart';

class CampusNavigationBar extends StatelessWidget {
  final int selectedIndex;

  const CampusNavigationBar({
    super.key,
    required this.selectedIndex,
  });

  void _navigate(BuildContext context, int index) {
    if (index == selectedIndex) return;

    Widget screen;

    switch (index) {
      case 0:
        screen = const HomeScreen();
        break;
      case 1:
        screen = const EventsScreen();
        break;
      case 2:
        screen = const AddEventScreen();
        break;
      default:
        screen = const HomeScreen();
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => screen,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      selectedIndex: selectedIndex,
      onDestinationSelected: (index) {
        _navigate(context, index);
      },
      backgroundColor: Colors.white,
      indicatorColor: AppTheme.teal.withValues(alpha: 0.15),
      destinations: const [
        NavigationDestination(
          icon: Icon(Icons.home_outlined),
          selectedIcon: Icon(Icons.home),
          label: 'Home',
        ),
        NavigationDestination(
          icon: Icon(Icons.event_outlined),
          selectedIcon: Icon(Icons.event),
          label: 'Events',
        ),
        NavigationDestination(
          icon: Icon(Icons.add_circle_outline),
          selectedIcon: Icon(Icons.add_circle),
          label: 'Add Event',
        ),
      ],
    );
  }
}
