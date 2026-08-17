import 'package:cloud_firestore/cloud_firestore.dart';

import 'firestore_paths.dart';

class FriendsService {
  FriendsService({FirebaseFirestore? db}) : _db = db ?? FirebaseFirestore.instance;

  final FirebaseFirestore _db;

  Stream<QuerySnapshot<Map<String, dynamic>>> streamFriends(String uid) {
    return FirestorePaths.userFriendsCol(_db, uid)
        .orderBy('createdAt', descending: true)
        .snapshots();
  }

  Stream<QuerySnapshot<Map<String, dynamic>>> streamFriendRequests(String uid) {
    return FirestorePaths.userFriendRequestsCol(_db, uid)
        .orderBy('createdAt', descending: true)
        .snapshots();
  }

  Future<void> sendFriendRequest({
    required String fromUid,
    required String toUid,
  }) async {
    final now = FieldValue.serverTimestamp();
    await FirestorePaths.userFriendRequestsCol(_db, toUid).doc(fromUid).set({
      'fromUid': fromUid,
      'toUid': toUid,
      'status': 'pending',
      'createdAt': now,
      'updatedAt': now,
    });
  }

  Future<void> acceptFriendRequest({
    required String currentUid,
    required String fromUid,
  }) async {
    final now = FieldValue.serverTimestamp();
    final batch = _db.batch();

    final currentFriends = FirestorePaths.userFriendsCol(_db, currentUid).doc(fromUid);
    final fromFriends = FirestorePaths.userFriendsCol(_db, fromUid).doc(currentUid);
    final requestRef = FirestorePaths.userFriendRequestsCol(_db, currentUid).doc(fromUid);

    batch.set(currentFriends, {'uid': fromUid, 'createdAt': now}, SetOptions(merge: true));
    batch.set(fromFriends, {'uid': currentUid, 'createdAt': now}, SetOptions(merge: true));
    batch.delete(requestRef);

    await batch.commit();
  }

  Future<void> removeFriend({
    required String uid,
    required String friendUid,
  }) async {
    final batch = _db.batch();
    batch.delete(FirestorePaths.userFriendsCol(_db, uid).doc(friendUid));
    batch.delete(FirestorePaths.userFriendsCol(_db, friendUid).doc(uid));
    await batch.commit();
  }
}

