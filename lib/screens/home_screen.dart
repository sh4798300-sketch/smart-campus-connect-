
import 'package:flutter/material.dart';

import '../widgets/campus_background.dart';
import '../widgets/statistic_card.dart';
import '../widgets/campus_navigation_bar.dart';
import '../widgets/weather_card.dart';
import '../theme/app_theme.dart';
import 'login_screen.dart';
import 'events_screen.dart';
import 'add_event_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  void _openEvents() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const EventsScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Smart Campus Connect',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            tooltip: 'Log out',
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(
                  builder: (context) => const LoginScreen(),
                ),
                (route) => false,
              );
            },
            icon: const Icon(Icons.logout),
          ),
        ],
      ),

      body: campusBackground(
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              // Premium campus hero banner
              ClipRRect(
                borderRadius: BorderRadius.circular(22),
                child: SizedBox(
                  height: 245,
                  width: double.infinity,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.asset(
                        'assets/images/campus_aerial.png',
                        fit: BoxFit.cover,
                        filterQuality: FilterQuality.high,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            color: AppTheme.navy,
                            child: const Icon(
                              Icons.school,
                              size: 70,
                              color: Colors.white,
                            ),
                          );
                        },
                      ),

                      // Dark gradient overlay
                      Container(
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.centerLeft,
                            end: Alignment.centerRight,
                            colors: [
                              Color(0xE817254E),
                              Color(0x9917254E),
                              Color(0x2217254E),
                            ],
                          ),
                        ),
                      ),

                      // Welcome text
                      const Padding(
                        padding: EdgeInsets.all(22),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Icon(
                              Icons.waving_hand,
                              color: Colors.amber,
                              size: 32,
                            ),
                            SizedBox(height: 12),
                            Text(
                              'Welcome to Campus!',
                              style: TextStyle(
                                fontSize: 25,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            SizedBox(height: 8),
                            Text(
                              'Stay connected. Explore more. '
                              'Make every campus moment count.',
                              style: TextStyle(
                                fontSize: 14,
                                height: 1.5,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 26),

              // Statistics section
              const Text(
                'Campus at a Glance',
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.navy,
                ),
              ),

              const SizedBox(height: 12),

              LayoutBuilder(
                builder: (context, constraints) {
                  final columns = constraints.maxWidth < 360 ? 1 : 3;

                  final cardWidth =
                      (constraints.maxWidth - (columns - 1) * 10) /
                          columns;

                  return Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: [
                      SizedBox(
                        width: cardWidth,
                        child: const StatisticCard(
                          icon: Icons.event,
                          title: 'Events',
                          value: '4+',
                        ),
                      ),
                      SizedBox(
                        width: cardWidth,
                        child: const StatisticCard(
                          icon: Icons.people_alt_outlined,
                          title: 'Community',
                          value: 'Active',
                        ),
                      ),
                      SizedBox(
                        width: cardWidth,
                        child: const StatisticCard(
                          icon: Icons.campaign_outlined,
                          title: 'Updates',
                          value: 'Latest',
                        ),
                      ),
                    ],
                  );
                },
              ),

              const SizedBox(height: 26),

              // Campus Weather section
              const Text(
                'Campus Weather',
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.navy,
                ),
              ),

              const SizedBox(height: 12),

              const WeatherCard(),

              const SizedBox(height: 26),

              // Explore section
              const Text(
                'Explore Your Campus',
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.navy,
                ),
              ),

              const SizedBox(height: 12),

              Card(
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  leading: const CircleAvatar(
                    backgroundColor: Color(0xFFE0F2F1),
                    child: Icon(
                      Icons.event_available,
                      color: AppTheme.teal,
                    ),
                  ),
                  title: const Text(
                    'Campus Events',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: const Text(
                    'Explore upcoming campus activities.',
                  ),
                  trailing: const Icon(
                    Icons.arrow_forward_ios,
                    size: 16,
                  ),
                  onTap: _openEvents,
                ),
              ),

              const SizedBox(height: 10),

              Card(
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  leading: const CircleAvatar(
                    backgroundColor: Color(0xFFE0E7FF),
                    child: Icon(
                      Icons.add_circle_outline,
                      color: AppTheme.navy,
                    ),
                  ),
                  title: const Text(
                    'Add an Event',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: const Text(
                    'Share a new campus activity.',
                  ),
                  trailing: const Icon(
                    Icons.arrow_forward_ios,
                    size: 16,
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const AddEventScreen(),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),

      bottomNavigationBar: const CampusNavigationBar(
        selectedIndex: 0,
      ),
    );
  }
}
