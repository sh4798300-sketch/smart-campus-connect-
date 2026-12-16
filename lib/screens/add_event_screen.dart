
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/campus_event.dart';
import '../theme/app_theme.dart';
import '../widgets/campus_background.dart';
import '../widgets/campus_navigation_bar.dart';

class AddEventScreen extends StatefulWidget {
  const AddEventScreen({super.key});

  @override
  State<AddEventScreen> createState() => _AddEventScreenState();
}

class _AddEventScreenState extends State<AddEventScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _titleController =
      TextEditingController();
  final TextEditingController _dateController =
      TextEditingController();
  final TextEditingController _locationController =
      TextEditingController();
  final TextEditingController _descriptionController =
      TextEditingController();

  DateTime? _selectedDate;
  bool _isSaving = false;

  @override
  void dispose() {
    _titleController.dispose();
    _dateController.dispose();
    _locationController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();

    final pickedDate = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? now,
      firstDate: DateTime(now.year - 1),
      lastDate: DateTime(now.year + 5),
    );

    if (pickedDate != null) {
      setState(() {
        _selectedDate = pickedDate;
        _dateController.text =
            '${_monthName(pickedDate.month)} ${pickedDate.day}, ${pickedDate.year}';
      });
    }
  }

  String _monthName(int month) {
    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];

    return months[month - 1];
  }

  Future<void> _saveEvent() async {
    // Validate all form fields first.
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (_isSaving) return;

    setState(() {
      _isSaving = true;
    });

    final newEvent = CampusEvent(
      title: _titleController.text.trim(),
      date: _dateController.text.trim(),
      location: _locationController.text.trim(),
      description: _descriptionController.text.trim(),
      image: 'assets/images/celebration.png',
      icon: Icons.event,
    );

    try {
      // Save event in Cloud Firestore.
      await FirebaseFirestore.instance
          .collection('events')
          .add(newEvent.toMap());

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Event saved to Firebase successfully!'),
          backgroundColor: AppTheme.teal,
        ),
      );

      // Return the newly created event object.
      Navigator.pop(context, newEvent);
    } catch (error) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Could not save event: $error'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isSaving = false;
        });
      }
    }
  }

  void _clearForm() {
    _formKey.currentState?.reset();

    _titleController.clear();
    _dateController.clear();
    _locationController.clear();
    _descriptionController.clear();

    setState(() {
      _selectedDate = null;
    });
  }

  InputDecoration _inputDecoration({
    required String hint,
    required IconData icon,
  }) {
    return InputDecoration(
      hintText: hint,
      prefixIcon: Icon(icon, color: AppTheme.teal),
      filled: true,
      fillColor: const Color(0xFFF8FAFC),
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 16,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(
          color: AppTheme.teal,
          width: 1.5,
        ),
      ),
    );
  }

  Widget _fieldLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        text,
        style: const TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 14,
          color: AppTheme.navy,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Add New Event',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: campusBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                // Event banner
                ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: SizedBox(
                    height: 155,
                    width: double.infinity,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Image.asset(
                          'assets/images/celebration.png',
                          fit: BoxFit.cover,
                          filterQuality: FilterQuality.high,
                        ),
                        Container(
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.centerLeft,
                              end: Alignment.centerRight,
                              colors: [
                                Color(0xE817254E),
                                Color(0x5517254E),
                              ],
                            ),
                          ),
                        ),
                        const Padding(
                          padding: EdgeInsets.all(20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.add_circle_outline,
                                color: Colors.white,
                                size: 32,
                              ),
                              SizedBox(height: 10),
                              Text(
                                'Create Something Amazing!',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 21,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: 5),
                              Text(
                                'Share your next campus activity.',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 18),

                // Form card
                Card(
                  elevation: 3,
                  shadowColor:
                      AppTheme.navy.withValues(alpha: 0.10),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Event Information',
                            style: TextStyle(
                              fontSize: 21,
                              fontWeight: FontWeight.bold,
                              color: AppTheme.navy,
                            ),
                          ),
                          const SizedBox(height: 6),
                          const Text(
                            'Enter the details of your campus event below.',
                            style: TextStyle(
                              color: Colors.black54,
                              fontSize: 13,
                            ),
                          ),

                          const SizedBox(height: 24),

                          // Event title
                          _fieldLabel('Event Title'),
                          TextFormField(
                            controller: _titleController,
                            textCapitalization:
                                TextCapitalization.sentences,
                            decoration: _inputDecoration(
                              hint: 'Enter event title',
                              icon: Icons.event,
                            ),
                            validator: (value) {
                              if (value == null ||
                                  value.trim().isEmpty) {
                                return 'Please enter an event title';
                              }

                              if (value.trim().length < 3) {
                                return 'Title must be at least 3 characters';
                              }

                              return null;
                            },
                          ),

                          const SizedBox(height: 20),

                          // Event date
                          _fieldLabel('Event Date'),
                          TextFormField(
                            controller: _dateController,
                            readOnly: true,
                            onTap: _pickDate,
                            decoration: _inputDecoration(
                              hint: 'Select event date',
                              icon: Icons.calendar_month,
                            ).copyWith(
                              suffixIcon: const Icon(
                                Icons.arrow_drop_down,
                                color: AppTheme.teal,
                              ),
                            ),
                            validator: (value) {
                              if (value == null ||
                                  value.trim().isEmpty) {
                                return 'Please select an event date';
                              }

                              return null;
                            },
                          ),

                          const SizedBox(height: 20),

                          // Event location
                          _fieldLabel('Event Location'),
                          TextFormField(
                            controller: _locationController,
                            textCapitalization:
                                TextCapitalization.words,
                            decoration: _inputDecoration(
                              hint: 'Enter event location',
                              icon: Icons.location_on,
                            ),
                            validator: (value) {
                              if (value == null ||
                                  value.trim().isEmpty) {
                                return 'Please enter an event location';
                              }

                              return null;
                            },
                          ),

                          const SizedBox(height: 20),

                          // Event description
                          _fieldLabel('Event Description'),
                          TextFormField(
                            controller: _descriptionController,
                            maxLines: 5,
                            textCapitalization:
                                TextCapitalization.sentences,
                            decoration: _inputDecoration(
                              hint: 'Describe your event...',
                              icon: Icons.description_outlined,
                            ).copyWith(
                              alignLabelWithHint: true,
                            ),
                            validator: (value) {
                              if (value == null ||
                                  value.trim().isEmpty) {
                                return 'Please enter an event description';
                              }

                              if (value.trim().length < 10) {
                                return 'Description must be at least 10 characters';
                              }

                              return null;
                            },
                          ),

                          const SizedBox(height: 26),

                          // Save button
                          SizedBox(
                            width: double.infinity,
                            height: 52,
                            child: ElevatedButton.icon(
                              onPressed:
                                  _isSaving ? null : _saveEvent,
                              icon: _isSaving
                                  ? const SizedBox(
                                      width: 18,
                                      height: 18,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                        color: Colors.white,
                                      ),
                                    )
                                  : const Icon(
                                      Icons.check_circle_outline,
                                    ),
                              label: Text(
                                _isSaving
                                    ? 'Publishing...'
                                    : 'Publish Event',
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppTheme.teal,
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius:
                                      BorderRadius.circular(14),
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(height: 10),

                          // Clear button
                          SizedBox(
                            width: double.infinity,
                            height: 48,
                            child: OutlinedButton.icon(
                              onPressed:
                                  _isSaving ? null : _clearForm,
                              icon: const Icon(Icons.refresh),
                              label: const Text('Clear Form'),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: AppTheme.navy,
                                side: const BorderSide(
                                  color: AppTheme.navy,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius:
                                      BorderRadius.circular(14),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: const CampusNavigationBar(
        selectedIndex: 2,
      ),
    );
  }
}
