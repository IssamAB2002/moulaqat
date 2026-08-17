import 'package:cloud_firestore/cloud_firestore.dart';

import 'firestore_paths.dart';

class NotificationsService {
  NotificationsService({FirebaseFirestore? db}) : _db = db ?? FirebaseFirestore.instance;

  final FirebaseFirestore _db;

  Stream<QuerySnapshot<Map<String, dynamic>>> streamNotifications(String uid, {int limit = 50}) {
    return FirestorePaths.userNotificationsCol(_db, uid)
        .orderBy('createdAt', descending: true)
        .limit(limit)
        .snapshots();
  }

  Future<void> markAsRead({required String uid, required String notificationId}) async {
    if (notificationId == FirestoreDocIds.meta) return;
    await FirestorePaths.userNotificationsCol(_db, uid).doc(notificationId).update({
      'read': true,
      'readAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> addNotification({
    required String uid,
    required String type,
    required String title,
    required String body,
  }) async {
    await FirestorePaths.userNotificationsCol(_db, uid).add({
      'type': type,
      'title': title,
      'body': body,
      'read': false,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }
}

