import 'package:cloud_firestore/cloud_firestore.dart';

import 'firestore_paths.dart';

class FirestoreBootstrapService {
  FirestoreBootstrapService({FirebaseFirestore? db}) : _db = db ?? FirebaseFirestore.instance;

  final FirebaseFirestore _db;

  Future<void> bootstrapNewUser({
    required String uid,
    required String email,
    String? phoneNumber,
    String? displayName,
    String? username,
    String? photoURL,
  }) async {
    final now = FieldValue.serverTimestamp();
    final inferredDisplayName = (displayName != null && displayName.trim().isNotEmpty)
        ? displayName.trim()
        : _inferNameFromEmail(email);

    final inferredUsername = (username != null && username.trim().isNotEmpty)
        ? _normalizeUsername(username.trim())
        : '@${_inferUsernameFromEmail(email)}';

    final batch = _db.batch();

    final userRef = FirestorePaths.userDoc(_db, uid);
    final profileRef = FirestorePaths.profileDoc(_db, uid);
    final prefsRef = FirestorePaths.userPreferencesDoc(_db, uid);

    batch.set(userRef, {
      'uid': uid,
      'email': email,
      'phoneNumber': phoneNumber,
      'createdAt': now,
      'updatedAt': now,
    });

    batch.set(profileRef, {
      'uid': uid,
      'displayName': inferredDisplayName,
      'username': inferredUsername,
      'bio': '',
      'location': '',
      'photoURL': photoURL,
      'createdAt': now,
      'updatedAt': now,
    });

    batch.set(prefsRef, {
      'language': 'English',
      'darkMode': false,
      'locationServices': true,
      'notificationsEnabled': true,
      'emailNotifications': true,
      'pushNotifications': true,
      'eventReminders': true,
      'createdAt': now,
      'updatedAt': now,
    });

    batch.set(
      FirestorePaths.userFriendsCol(_db, uid).doc(FirestoreDocIds.meta),
      {
        'count': 0,
        'updatedAt': now,
      },
    );

    batch.set(
      FirestorePaths.userFriendRequestsCol(_db, uid).doc(FirestoreDocIds.meta),
      {
        'count': 0,
        'updatedAt': now,
      },
    );

    batch.set(
      FirestorePaths.userNotificationsCol(_db, uid).doc(FirestoreDocIds.meta),
      {
        'unreadCount': 0,
        'updatedAt': now,
      },
    );

    final welcomeRef = FirestorePaths.userNotificationsCol(_db, uid).doc();
    batch.set(welcomeRef, {
      'type': 'welcome',
      'title': 'Welcome to Moulaqat',
      'body': 'Your account is ready. Create your first event!',
      'read': false,
      'createdAt': now,
    });

    batch.set(
      FirestorePaths.userDoc(_db, uid).collection(FirestoreCollections.meta).doc(FirestoreDocIds.bootstrap),
      {
        'schemaVersion': 1,
        'bootstrappedAt': now,
      },
    );

    await batch.commit();
  }

  String _inferNameFromEmail(String email) {
    final at = email.indexOf('@');
    if (at <= 0) return 'User';
    final local = email.substring(0, at);
    if (local.isEmpty) return 'User';
    return local[0].toUpperCase() + local.substring(1);
  }

  String _inferUsernameFromEmail(String email) {
    final at = email.indexOf('@');
    final local = (at <= 0) ? email : email.substring(0, at);
    final cleaned = local.replaceAll(RegExp(r'[^a-zA-Z0-9_]+'), '_').toLowerCase();
    return cleaned.isEmpty ? 'user' : cleaned;
  }

  String _normalizeUsername(String username) {
    final withAt = username.startsWith('@') ? username : '@$username';
    return withAt.replaceAll(' ', '');
  }
}

