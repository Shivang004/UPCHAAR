import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:intl/intl.dart';
import '../../appointments/domain/appointment_model.dart';

class LiveQueueScreen extends ConsumerStatefulWidget {
  final AppointmentModel appointment;

  const LiveQueueScreen({super.key, required this.appointment});

  @override
  ConsumerState<LiveQueueScreen> createState() => _LiveQueueScreenState();
}

class _LiveQueueScreenState extends ConsumerState<LiveQueueScreen> {
  late DatabaseReference _queueRef;

  @override
  void initState() {
    super.initState();
    final dateStr = DateFormat('yyyy-MM-dd').format(widget.appointment.date);
    _queueRef = FirebaseDatabase.instance
        .ref('live_queues')
        .child(widget.appointment.hospitalId)
        .child('departments')
        .child(widget.appointment.departmentId)
        .child(dateStr);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Live Queue'),
        centerTitle: true,
      ),
      body: StreamBuilder<DatabaseEvent>(
        stream: _queueRef.onValue,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final data = snapshot.data?.snapshot.value as Map<dynamic, dynamic>?;

          if (data == null) {
            return const Center(child: Text('Queue not active yet.'));
          }

          final int currentToken = data['current_token_serving'] as int? ?? 0;
          final int estimatedTimePerPatient =
              data['estimated_time_per_patient'] as int? ?? 10;
          final int myToken = widget.appointment.tokenNumber;

          // Calculate wait time
          final tokensAhead = (myToken - currentToken).clamp(0, 9999);
          final waitTimeMins = tokensAhead * estimatedTimePerPatient;

          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Card(
                  elevation: 4,
                  child: Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Column(
                      children: [
                        Text(
                          'Your Token',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        Text(
                          '$myToken',
                          style: Theme.of(context).textTheme.displayLarge?.copyWith(
                                color: Colors.teal,
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 32),
                Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox(
                      height: 200,
                      width: 200,
                      child: CircularProgressIndicator(
                        value: myToken > 0 ? currentToken / myToken : 0,
                        strokeWidth: 12,
                        backgroundColor: Colors.grey.shade200,
                        color: Colors.orange,
                      ),
                    ),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Now Serving',
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                        Text(
                          '$currentToken',
                          style: Theme.of(context).textTheme.displayMedium,
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 32),
                Center(
                  child: Text(
                    tokensAhead > 0
                        ? 'Est. Wait Time: $waitTimeMins mins'
                        : 'It\'s your turn!',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          color: tokensAhead > 0 ? Colors.black87 : Colors.green,
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                ),
                const Spacer(),
                FilledButton.icon(
                  onPressed: () {
                    // Show dialog or navigate to map screen
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: const Text('Department Map'),
                        content: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.map, size: 50, color: Colors.grey),
                            const SizedBox(height: 16),
                            const Text('Floor 2, Room 204'),
                            // In real app, load image from URL
                            Container(
                              height: 200,
                              color: Colors.grey.shade200,
                              child: const Center(child: Text('Map Image Placeholder')),
                            ),
                          ],
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text('Close'),
                          )
                        ],
                      ),
                    );
                  },
                  icon: const Icon(Icons.map),
                  label: const Text('Show Way to Department'),
                  style: FilledButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
