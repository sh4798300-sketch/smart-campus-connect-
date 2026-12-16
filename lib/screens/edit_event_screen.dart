
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/campus_event.dart';
import '../theme/app_theme.dart';
import '../widgets/campus_background.dart';

class EditEventScreen extends StatefulWidget {
  final CampusEvent event;

  const EditEventScreen({
    super.key,
    required this.event,
  });

  @override
  State<EditEventScreen> createState() => _EditEventScreenState();
}

class _EditEventScreenState extends State<EditEventScreen> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _titleController;
  late final TextEditingController _dateController;
  late final TextEditingController _locationController;
  late final TextEditingController _descriptionController;

  bool _isSaving = false;

  @override
  void initState() {
    super.initState();

    _titleController =
        TextEditingController(text: widget.event.title);
    _dateController =
        TextEditingController(text: widget.event.date);
    _locationController =
        TextEditingController(text: widget.event.location);
    _descriptionController =
        TextEditingController(text: widget.event.description);
  }

  @override
  void dispose() {
    _titleController.dispose();
    _dateController.dispose();
    _locationController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _updateEvent() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (widget.event.id == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('This event cannot be edited in Firebase.'),
        ),
      );
      return;
    }

    setState(() {
      _isSaving = true;
    });

    final updatedEvent = CampusEvent(
      id: widget.event.id,
      title: _titleController.text.trim(),
      date: _dateController.text.trim(),
      location: _locationController.text.trim(),
      description: _descriptionController.text.trim(),
      image: widget.event.image,
      icon: widget.event.icon,
    );

    try {
      await FirebaseFirestore.instance
          .collection('events')
          .doc(widget.event.id)
          .update(updatedEvent.toMap());

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Event updated successfully!'),
          backgroundColor: AppTheme.teal,
        ),
      );

      Navigator.pop(context, updatedEvent);
    } catch (error) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Could not update event: $error'),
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Event'),
        centerTitle: true,
      ),
      body: campusBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Card(
              elevation: 4,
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
                        'Update Event Information',
                        style: TextStyle(
                          fontSize: 21,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.navy,
                        ),
                      ),

                      const SizedBox(height: 22),

                      _buildField(
                        label: 'Event Title',
                        controller: _titleController,
                        icon: Icons.event,
                        minLength: 3,
                      ),

                      const SizedBox(height: 18),

                      _buildField(
                        label: 'Event Date',
                        controller: _dateController,
                        icon: Icons.calendar_month,
                      ),

                      const SizedBox(height: 18),

                      _buildField(
                        label: 'Event Location',
                        controller: _locationController,
                        icon: Icons.location_on,
                      ),

                      const SizedBox(height: 18),

                      _buildField(
                        label: 'Event Description',
                        controller: _descriptionController,
                        icon: Icons.description,
                        minLength: 10,
                        maxLines: 5,
                      ),

                      const SizedBox(height: 28),

                      SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: ElevatedButton.icon(
                          onPressed:
                              _isSaving ? null : _updateEvent,
                          icon: _isSaving
                              ? const SizedBox(
                                  width: 18,
                                  height: 18,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: Colors.white,
                                  ),
                                )
                              : const Icon(Icons.save),
                          label: Text(
                            _isSaving
                                ? 'Updating...'
                                : 'Save Changes',
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppTheme.teal,
                            foregroundColor: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildField({
    required String label,
    required TextEditingController controller,
    required IconData icon,
    int minLength = 1,
    int maxLines = 1,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            color: AppTheme.navy,
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          maxLines: maxLines,
          decoration: InputDecoration(
            prefixIcon: Icon(icon, color: AppTheme.teal),
            filled: true,
            fillColor: const Color(0xFFF8FAFC),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return 'Please enter $label';
            }

            if (value.trim().length < minLength) {
              return '$label must be at least $minLength characters';
            }

            return null;
          },
        ),
      ],
    );
  }
}
