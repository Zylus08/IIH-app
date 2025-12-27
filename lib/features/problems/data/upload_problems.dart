import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:india_israel_hack_app/features/problems/model/problem_statement.dart';

class ProblemStatementsViewModel extends ChangeNotifier {
  final List<ProblemStatement> _problems = [/* ... same as before ... */];

  List<ProblemStatement> get problems => _problems;

  void toggleExpansion(int index) {
    for (int i = 0; i < _problems.length; i++) {
      _problems[i].isExpanded = i == index ? !_problems[i].isExpanded : false;
    }
    notifyListeners();
  }

  Future<void> uploadToFirebase() async {
    final collection = FirebaseFirestore.instance.collection('problem_statements');

    for (var problem in _problems) {
      await collection.add(problem.toMap());
    }
  }
}
