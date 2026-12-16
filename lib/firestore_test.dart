
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const FirestoreTestApp());
}

class FirestoreTestApp extends StatefulWidget {
  const FirestoreTestApp({super.key});

  @override
  State<FirestoreTestApp> createState() => _FirestoreTestAppState();
}

class _FirestoreTestAppState extends State<FirestoreTestApp> {
  String status = 'Press the button to test Firestore.';
  bool loading = false;

  Future<void> testFirestore() async {
    setState(() {
      loading = true;
      status = 'Testing connection...';
    });

    try {
      // Write a test document
      final doc = await FirebaseFirestore.instance
          .collection('connection_tests')
          .add({
        'message': 'Smart Campus Connect is connected!',
        'createdAt': FieldValue.serverTimestamp(),
      });

      // Read the same document
      final result = await doc.get();

      if (result.exists) {
        setState(() {
          status = 'SUCCESS!\n\n'
              'Firestore is connected.\n'
              'Document written and read successfully.\n\n'
              'Document ID: ${doc.id}';
        });
      }
    } catch (e) {
      setState(() {
        status = 'CONNECTION FAILED!\n\n$e';
      });
    } finally {
      setState(() {
        loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Firestore Connection Test'),
          backgroundColor: const Color(0xFF172554),
          foregroundColor: Colors.white,
        ),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.cloud_done,
                  size: 70,
                  color: Color(0xFF0D9488),
                ),
                const SizedBox(height: 25),
                Text(
                  status,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 25),
                ElevatedButton(
                  onPressed: loading ? null : testFirestore,
                  child: Text(
                    loading ? 'Testing...' : 'Test Firestore Connection',
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
