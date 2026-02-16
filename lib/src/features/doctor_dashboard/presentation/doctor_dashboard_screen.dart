import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:intl/intl.dart';
import '../../queue_management/data/firestore_service.dart';
import '../../authentication/data/auth_repository.dart';

class DoctorDashboardScreen extends ConsumerStatefulWidget {
  const DoctorDashboardScreen({super.key});

  @override
  ConsumerState<DoctorDashboardScreen> createState() => _DoctorDashboardScreenState();
}

class _DoctorDashboardScreenState extends ConsumerState<DoctorDashboardScreen> {
  // Hardcoded for MVP
  final String hospitalId = 'hospital_1'; 
  final String departmentId = 'cardio';

  late DatabaseReference _queueRef;

  @override
  void initState() {
    super.initState();
    final dateStr = DateFormat('yyyy-MM-dd').format(DateTime.now());
    _queueRef = FirebaseDatabase.instance
        .ref('live_queues')
        .child(hospitalId)
        .child('departments')
        .child(departmentId)
        .child(dateStr);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Doctor Dashboard'),
        actions: [
          IconButton(
            onPressed: () {
              ref.read(authRepositoryProvider).signOut();
            },
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: StreamBuilder<DatabaseEvent>(
        stream: _queueRef.onValue,
        builder: (context, snapshot) {
          int currentToken = 0;
          int totalTokens = 0;

          if (snapshot.hasData && snapshot.data!.snapshot.value != null) {
            final data = snapshot.data!.snapshot.value as Map<dynamic, dynamic>;
            currentToken = data['current_token_serving'] as int? ?? 0;
            totalTokens = data['total_tokens'] as int? ?? 0;
          }

          return Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _StatusCard(
                  title: 'Now Serving',
                  value: '$currentToken',
                  color: Colors.green.shade100,
                ),
                const SizedBox(height: 16),
                _StatusCard(
                  title: 'Total Tokens',
                  value: '$totalTokens',
                  color: Colors.blue.shade100,
                ),
                const SizedBox(height: 16),
                _StatusCard(
                  title: 'Pending',
                  value: '${totalTokens - currentToken}',
                  color: Colors.orange.shade100,
                ),
                const Spacer(),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          // Mark absent logic (same increment for queue, but different status update in firestore)
                          _nextPatient();
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Marked Absent')),
                          );
                        },
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 20),
                          foregroundColor: Colors.red,
                        ),
                        child: const Text('Mark Absent'),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: FilledButton(
                        onPressed: _nextPatient,
                        style: FilledButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 20),
                        ),
                        child: const Text('Next Patient'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 32),
              ],
            ),
          );
        },
      ),
    );
  }

  void _nextPatient() {
    ref.read(firestoreServiceProvider).nextPatient(
      hospitalId, 
      departmentId, 
      DateTime.now()
    );
  }
}

class _StatusCard extends StatelessWidget {
  final String title;
  final String value;
  final Color color;

  const _StatusCard({
    required this.title,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: color,
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            Text(
              value,
              style: Theme.of(context).textTheme.displaySmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
