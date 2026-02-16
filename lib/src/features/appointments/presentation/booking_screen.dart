import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../queue_management/data/firestore_service.dart';
import '../../authentication/data/auth_repository.dart';
import '../../queue_management/presentation/live_queue_screen.dart'; // For navigation after booking
import '../../appointments/domain/appointment_model.dart';

class BookingScreen extends ConsumerStatefulWidget {
  final String hospitalId;
  const BookingScreen({super.key, required this.hospitalId});

  @override
  ConsumerState<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends ConsumerState<BookingScreen> {
  // Mock Data for Departments
  final List<Map<String, dynamic>> departments = [
    {'id': 'cardio', 'name': 'Cardiology', 'icon': Icons.favorite},
    {'id': 'ortho', 'name': 'Orthopedics', 'icon': Icons.accessibility},
    {'id': 'derma', 'name': 'Dermatology', 'icon': Icons.face},
    {'id': 'general', 'name': 'General', 'icon': Icons.local_hospital},
  ];

  String? selectedDeptId;
  DateTime? selectedDate;
  bool isBooking = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Book Appointment')),
      body: Stepper(
        currentStep: selectedDeptId == null ? 0 : 1,
        controlsBuilder: (context, details) => const SizedBox.shrink(), // Custom controls
        steps: [
          Step(
            title: const Text('Select Department'),
            content: GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
              ),
              itemCount: departments.length,
              itemBuilder: (context, index) {
                final dept = departments[index];
                final isSelected = selectedDeptId == dept['id'];
                return InkWell(
                  onTap: () {
                    setState(() {
                      selectedDeptId = dept['id'];
                      selectedDate = null; // Reset date if dept changes
                    });
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: isSelected ? Colors.teal.shade100 : Colors.white,
                      border: Border.all(
                        color: isSelected ? Colors.teal : Colors.grey.shade300,
                        width: 2,
                      ),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(dept['icon'], size: 48, color: Colors.teal),
                        const SizedBox(height: 12),
                        Text(
                          dept['name'],
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
            isActive: selectedDeptId == null,
            state: selectedDeptId != null ? StepState.complete : StepState.editing,
          ),
          Step(
            title: const Text('Select Date'),
            content: Column(
              children: [
                if (selectedDeptId != null) ...[
                  SizedBox(
                    height: 300,
                    child: GridView.builder(
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 7, 
                        mainAxisSpacing: 8,
                        crossAxisSpacing: 8,
                      ),
                      itemCount: 14, // Next 14 days
                      itemBuilder: (context, index) {
                        final date = DateTime.now().add(Duration(days: index));
                        final isSelected = selectedDate?.day == date.day && 
                                           selectedDate?.month == date.month;
                        
                        // Mock Traffic Logic
                        Color trafficColor;
                        if (index % 7 == 0 || index % 7 == 6) {
                          trafficColor = Colors.red.shade100; // Weekend high traffic
                        } else if (index % 2 == 0) {
                          trafficColor = Colors.green.shade100;
                        } else {
                          trafficColor = Colors.yellow.shade100;
                        }

                        return InkWell(
                          onTap: () {
                            setState(() {
                              selectedDate = date;
                            });
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              color: isSelected ? Colors.teal : trafficColor,
                              borderRadius: BorderRadius.circular(8),
                              border: isSelected 
                                ? Border.all(color: Colors.white, width: 2)
                                : null,
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  DateFormat('E').format(date)[0],
                                  style: TextStyle(
                                    fontSize: 10,
                                    color: isSelected ? Colors.white : Colors.black,
                                  ),
                                ),
                                Text(
                                  '${date.day}',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: isSelected ? Colors.white : Colors.black,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 24),
                  if (selectedDate != null)
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        onPressed: isBooking ? null : _confirmBooking,
                        child: isBooking 
                          ? const CircularProgressIndicator(color: Colors.white)
                          : const Text('Confirm Booking'),
                      ),
                    ),
                ],
              ],
            ),
            isActive: selectedDeptId != null,
          ),
        ],
      ),
    );
  }

  Future<void> _confirmBooking() async {
    setState(() => isBooking = true);
    
    try {
      final user = ref.read(authRepositoryProvider).currentUser;
      if (user == null) throw Exception('User not logged in');

      final token = await ref.read(firestoreServiceProvider).generateToken(
        userId: user.uid,
        hospitalId: widget.hospitalId,
        departmentId: selectedDeptId!,
        date: selectedDate!,
      );

      if (!mounted) return;

      // Create a temporary appointment model to pass to the next screen
      // In a real app we'd fetch the created appointment ID or just pass these details
      final appointment = AppointmentModel(
        id: 'new_id', // placeholder
        userId: user.uid,
        hospitalId: widget.hospitalId, 
        departmentId: selectedDeptId!,
        tokenNumber: token,
        status: AppointmentStatus.queued,
        date: selectedDate!,
      );

      // Navigate to Live Queue or Success Screen
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => LiveQueueScreen(appointment: appointment),
        ),
      );

    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Booking Failed: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => isBooking = false);
    }
  }
}
