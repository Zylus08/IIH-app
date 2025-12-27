import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:india_israel_hack_app/features/problems/model/problem_statement.dart';

class ProblemStatementsViewModel extends ChangeNotifier {
  final List<ProblemStatement> _problems = [
    ProblemStatement(
      title: 'AI–Powered Early Disease Detection',
      subtitle: ' • Healthcare Innovation Lab',
      description: 'Develop AI algorithms for early detection of diseases using medical imaging and patient data patterns.',
    ),
    ProblemStatement(
      title: 'Telemedicine Platform for Remote Care',
      subtitle: ' • Digital Health Consortium',
      description: 'Create a comprehensive telemedicine solution enabling remote consultations and care coordination.',
    ),
    ProblemStatement(
      title: 'Wearable Health Monitoring System',
      subtitle: ' • MedTech Innovations',
      description: 'Design smart wearable devices for continuous health monitoring with real-time alerts and analytics.',
    ),
    ProblemStatement(
      title: 'AR/VR Medical Training Simulator',
      subtitle: ' • VRSteps',
      description: 'Build immersive AR/VR training platforms for medical professionals to practice procedures safely.',
    ),
    ProblemStatement(
      title: 'Healthcare Data Analytics Platform',
      subtitle: ' • DataHealth Solutions',
      description: 'Develop advanced analytics tools for healthcare data to improve patient outcomes and efficiency.',
    ),
    ProblemStatement(
      title: 'Digital Therapeutics Solution',
      subtitle: ' •  Therapeutic Tech',
      description: 'Create evidence-based digital interventions for managing chronic diseases and mental health.',
    ),
    ProblemStatement(
      title: 'Open Innovation Challenge',
      subtitle: ' • Open Category',
      description: 'Propose your own innovative healthcare solution addressing unmet medical needs or improving systems.',
    ),
  ];

  List<ProblemStatement> get problems => _problems;

  void toggleExpansion(int index) {
    for (int i = 0; i < _problems.length; i++) {
      _problems[i].isExpanded = i == index ? !_problems[i].isExpanded : false;
    }
    notifyListeners();
  }

  /// Uploads problems to Firebase Firestore under the `problem_statements` collection.
  Future<void> uploadToFirebase() async {
    final collection = FirebaseFirestore.instance.collection('problem_statements');

    // Optional: prevent duplicates by checking if collection is already populated
    final existing = await collection.limit(1).get();
    if (existing.docs.isNotEmpty) {
      debugPrint('🟡 Problem statements already uploaded, skipping.');
      return;
    }

    for (final problem in _problems) {
      await collection.add(problem.toMap());
    }

    debugPrint('✅ Problem statements uploaded successfully.');
  }
} 