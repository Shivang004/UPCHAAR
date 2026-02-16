import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upchaar/src/features/authentication/data/auth_repository.dart';// import '../appointments/presentation/department_selection_screen.dart'; // Will implement next

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authRepositoryProvider).currentUser;
    // Mock user name if null or anon
    final userName = user?.displayName ?? 'Rahul Kumar'; 

    return Scaffold(
      appBar: AppBar(
        title: const Text('Upchaar'),
        actions: [
          IconButton(
            onPressed: () {
              // Toggle Language Logic (Mock)
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Language switched to Hindi (Mock)')),
              );
            },
            icon: const Icon(Icons.language),
          ),
          IconButton(
            onPressed: () {
              ref.read(authRepositoryProvider).signOut();
            },
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Namaste, $userName',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.teal.shade800,
                  ),
            ),
            const SizedBox(height: 24),
            TextField(
              decoration: InputDecoration(
                hintText: 'Search Hospitals or Doctors...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                filled: true,
                fillColor: Colors.grey.shade50,
              ),
            ),
            const SizedBox(height: 32),
            Row(
              children: [
                Expanded(
                  child: _ActionCard(
                    title: 'In-Hospital\nVisit',
                    icon: Icons.local_hospital_outlined,
                    color: Colors.blue.shade100,
                    onTap: () {
                      // Navigate to Department Selection
                      // Navigator.push(context, MaterialPageRoute(builder: (_) => DepartmentSelectionScreen()));
                      ScaffoldMessenger.of(context).showSnackBar(
                         const SnackBar(content: Text('Navigating to Appointment Flow...')),
                      );
                    },
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _ActionCard(
                    title: 'Telemedicine\nConsult',
                    icon: Icons.video_call_outlined,
                    color: Colors.orange.shade100,
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Telemedicine coming soon!')),
                      );
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),
            Text(
              'Upcoming Appointments',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 16),
            // Mock Appointment Card
            Card(
              child: ListTile(
                leading: const CircleAvatar(
                  backgroundColor: Colors.teal,
                  child: Icon(Icons.calendar_today, color: Colors.white),
                ),
                title: const Text('Cardiology Checkup'),
                subtitle: const Text('AIIMS Delhi • Today, 10:00 AM'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                   // Navigate to Live Queue logic
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ActionCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _ActionCard({
    required this.title,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        height: 160,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(16),
        ),
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 48, color: Colors.black87),
            const SizedBox(height: 16),
            Text(
              title,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
