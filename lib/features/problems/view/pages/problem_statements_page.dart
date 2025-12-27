import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:india_israel_hack_app/core/navigation/view/drawer_scaffold.dart';
import 'package:india_israel_hack_app/features/problems/model/problem_statement.dart';
import 'package:india_israel_hack_app/features/problems/view/widgets/problem_statement_tile.dart';

class ProblemStatementsPage extends StatefulWidget {
  const ProblemStatementsPage({super.key});

  @override
  State<ProblemStatementsPage> createState() => _ProblemStatementsPageState();
}

class _ProblemStatementsPageState extends State<ProblemStatementsPage> {
  late Future<List<ProblemStatement>> _futureProblems;

  @override
  void initState() {
    super.initState();
    _futureProblems = fetchProblemStatements();
  }

  Future<List<ProblemStatement>> fetchProblemStatements() async {
    final snapshot = await FirebaseFirestore.instance
        .collection('problem_statements')
        .get();
    return snapshot.docs.map((doc) {
      final data = doc.data();
      return ProblemStatement(
        title: data['title'] ?? '',
        subtitle: data['subtitle'] ?? '',
        description: data['description'] ?? '',
        isExpanded: false,
      );
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return DrawerScaffold(
      appBar: AppBar(
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu, size: 36),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
        title: const Text('Problem Statements'),
      ),
      body: FutureBuilder<List<ProblemStatement>>(
        future: _futureProblems,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error loading data: ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('No problem statements found.'));
          }

          final problems = snapshot.data!;
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: problems.length,
            itemBuilder: (context, index) {
              return ProblemStatementTile(
                problem: problems[index],
                onTap: () {
                  setState(() {
                    for (int i = 0; i < problems.length; i++) {
                      problems[i].isExpanded = i == index
                          ? !problems[i].isExpanded
                          : false;
                    }
                  });
                },
              );
            },
          );
        },
      ),
    );
  }
}
