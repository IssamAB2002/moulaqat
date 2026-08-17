import 'package:cloud_firestore/cloud_firestore.dart';

import 'firestore_paths.dart';

class ProfileService {
  ProfileService({FirebaseFirestore? db}) : _db = db ?? FirebaseFirestore.instance;

  final FirebaseFirestore _db;

  Stream<DocumentSnapshot<Map<String, dynamic>>> streamProfile(String uid) {
    return FirestorePaths.profileDoc(_db, uid).snapshots();
  }

  Future<void> updateProfile({
    required String uid,
    String? displayName,
    String? username,
    String? bio,
    String? location,
    String? photoURL,
  }) async {
    final data = <String, dynamic>{
      'updatedAt': FieldValue.serverTimestamp(),
    };

    if (displayName != null) data['displayName'] = displayName;
    if (username != null) data['username'] = username;
    if (bio != null) data['bio'] = bio;
    if (location != null) data['location'] = location;
    if (photoURL != null) data['photoURL'] = photoURL;

    await FirestorePaths.profileDoc(_db, uid).set(data, SetOptions(merge: true));
  }
}

