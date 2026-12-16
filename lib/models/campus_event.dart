
import 'package:flutter/material.dart';

class CampusEvent {
  final String? id;
  final String title;
  final String date;
  final String location;
  final String description;
  final String image;
  final IconData icon;

  CampusEvent({
    this.id,
    required this.title,
    required this.date,
    required this.location,
    required this.description,
    required this.image,
    required this.icon,
  });

  // Convert event into a Firestore-compatible map.
  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'date': date,
      'location': location,
      'description': description,
      'image': image,
      'iconCodePoint': icon.codePoint,
      'iconFontFamily': icon.fontFamily,
      'iconFontPackage': icon.fontPackage,
    };
  }

  // Convert Firestore data back into a CampusEvent.
  factory CampusEvent.fromMap(
    Map<String, dynamic> map, {
    String? documentId,
  }) {
    final int code =
        (map['iconCodePoint'] as num?)?.toInt() ?? 0;

    return CampusEvent(
      id: documentId,
      title: map['title'] ?? '',
      date: map['date'] ?? '',
      location: map['location'] ?? '',
      description: map['description'] ?? '',
      image: map['image'] ?? '',
      icon: _getIcon(code),
    );
  }

  // Get predefined Flutter icons using their saved code points.
  static IconData _getIcon(int code) {
    const Map<int, IconData> iconMap = {
      0xe8f9: Icons.school,
      0xe80c: Icons.computer,
      0xe532: Icons.sports_soccer,
      0xe0ef: Icons.groups,
      0xe87c: Icons.celebration,
    };

    return iconMap[code] ?? Icons.event;
  }
}

// Five sample events required for Assignment 3.
final List<CampusEvent> campusEvents = [
  CampusEvent(
    title: 'Welcome to Campus',
    date: 'November 02, 2026',
    location: 'Main Auditorium',
    description:
        'Join fellow students for a welcoming campus gathering. '
        'Meet new people, learn about campus facilities, and start '
        'your university journey with confidence.',
    image: 'assets/images/campus_aerial.png',
    icon: Icons.school,
  ),
  CampusEvent(
    title: 'Technology Exhibition',
    date: 'November 05, 2026',
    location: 'Computer Science Department',
    description:
        'Explore student projects, software demonstrations, and '
        'creative technology ideas. Students can learn from each '
        'other and share their own projects.',
    image: 'assets/images/student_workshop.png',
    icon: Icons.computer,
  ),
  CampusEvent(
    title: 'Sports Day',
    date: 'November 10, 2026',
    location: 'University Sports Ground',
    description:
        'Take part in campus sports activities and support your '
        'classmates. Enjoy a day of teamwork, healthy competition, '
        'and university spirit.',
    image: 'assets/images/sports_day.png',
    icon: Icons.sports_soccer,
  ),
  CampusEvent(
    title: 'Student Workshop',
    date: 'November 15, 2026',
    location: 'Seminar Hall',
    description:
        'Attend a student-focused workshop to improve communication, '
        'teamwork, and practical learning skills.',
    image: 'assets/images/student_workshop.png',
    icon: Icons.groups,
  ),
  CampusEvent(
    title: 'Cultural Day',
    date: 'November 20, 2026',
    location: 'University Main Ground',
    description:
        'Celebrate different cultures through traditional clothing, '
        'food, music, and student performances.',
    image: 'assets/images/cultural_day.png',
    icon: Icons.celebration,
  ),
];
