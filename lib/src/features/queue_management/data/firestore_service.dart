import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_database/firebase_database.dart' as rtdb;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:intl/intl.dart';

import '../domain/hospital_model.dart';
import '../../appointments/domain/appointment_model.dart';

part 'firestore_service.g.dart';

@riverpod
FirestoreService firestoreService(FirestoreServiceRef ref) {
  return FirestoreService(
    FirebaseFirestore.instance,
    rtdb.FirebaseDatabase.instance,
  );
}

class FirestoreService {
  final FirebaseFirestore _firestore;
  final rtdb.FirebaseDatabase _realtimeDb;

  FirestoreService(this._firestore, this._realtimeDb);

  // Constants
  static const String _usersCollection = 'users';
  static const String _hospitalsCollection = 'hospitals';
  static const String _appointmentsCollection = 'appointments';
  static const String _liveQueuesNode = 'live_queues';

  /// Generates a token for a user in a specific department
  Future<int> generateToken({
    required String userId,
    required String hospitalId,
    required String departmentId,
    required DateTime date,
  }) async {
    final dateStr = DateFormat('yyyy-MM-dd').format(date);

    final queueRef = _realtimeDb
        .ref(_liveQueuesNode)
        .child(hospitalId)
        .child('departments')
        .child(departmentId)
        .child(dateStr);

    const int estimatedTimePerPatient = 10;

    final rtdb.TransactionResult result =
    await queueRef.runTransaction((Object? post) {
      if (post == null) {
        return rtdb.Transaction.success({
          'current_token_serving': 0,
          'total_tokens': 1,
          'estimated_time_per_patient': estimatedTimePerPatient,
        });
      }

      final Map<dynamic, dynamic> data =
      Map<dynamic, dynamic>.from(post as Map);

      final int currentTotal = data['total_tokens'] as int? ?? 0;
      data['total_tokens'] = currentTotal + 1;

      data.putIfAbsent('current_token_serving', () => 0);
      data.putIfAbsent(
          'estimated_time_per_patient', () => estimatedTimePerPatient);

      return rtdb.Transaction.success(data);
    });

    if (!result.committed) {
      throw Exception('Failed to generate token');
    }

    final data =
    Map<dynamic, dynamic>.from(result.snapshot.value as Map);
    final int newTokenNumber = data['total_tokens'] as int;

    final appointmentId =
        _firestore.collection(_appointmentsCollection).doc().id;

    await _firestore
        .collection(_appointmentsCollection)
        .doc(appointmentId)
        .set({
      'id': appointmentId,
      'user_id': userId,
      'hospital_id': hospitalId,
      'department_id': departmentId,
      'token_number': newTokenNumber,
      'status': 'queued',
      'date': Timestamp.fromDate(date),
    });

    return newTokenNumber;
  }

  /// Doctor: move to next patient
  Future<void> nextPatient(
      String hospitalId, String departmentId, DateTime date) async {
    final dateStr = DateFormat('yyyy-MM-dd').format(date);

    final queueRef = _realtimeDb
        .ref(_liveQueuesNode)
        .child(hospitalId)
        .child('departments')
        .child(departmentId)
        .child(dateStr);

    await queueRef.runTransaction((Object? post) {
      if (post == null) {
        return rtdb.Transaction.abort();
      }

      final Map<dynamic, dynamic> data =
      Map<dynamic, dynamic>.from(post as Map);

      final int currentServing =
          data['current_token_serving'] as int? ?? 0;
      final int total = data['total_tokens'] as int? ?? 0;

      if (currentServing < total) {
        data['current_token_serving'] = currentServing + 1;
      }

      return rtdb.Transaction.success(data);
    });
  }
}