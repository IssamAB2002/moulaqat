import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreCollections {
  static const String users = 'users';
  static const String profiles = 'profiles';
  static const String events = 'events';

  static const String friends = 'friends';
  static const String friendRequests = 'friend_requests';
  static const String notifications = 'notifications';
  static const String settings = 'settings';
  static const String meta = 'meta';
}

class FirestoreDocIds {
  static const String meta = '__meta';
  static const String preferences = 'preferences';
  static const String bootstrap = 'bootstrap';
}

class FirestorePaths {
  static CollectionReference<Map<String, dynamic>> usersCol(FirebaseFirestore db) =>
      db.collection(FirestoreCollections.users);

  static DocumentReference<Map<String, dynamic>> userDoc(
    FirebaseFirestore db,
    String uid,
  ) =>
      usersCol(db).doc(uid);

  static CollectionReference<Map<String, dynamic>> profilesCol(
    FirebaseFirestore db,
  ) =>
      db.collection(FirestoreCollections.profiles);

  static DocumentReference<Map<String, dynamic>> profileDoc(
    FirebaseFirestore db,
    String uid,
  ) =>
      profilesCol(db).doc(uid);

  static CollectionReference<Map<String, dynamic>> eventsCol(
    FirebaseFirestore db,
  ) =>
      db.collection(FirestoreCollections.events);

  static DocumentReference<Map<String, dynamic>> eventDoc(
    FirebaseFirestore db,
    String eventId,
  ) =>
      eventsCol(db).doc(eventId);

  static CollectionReference<Map<String, dynamic>> userFriendsCol(
    FirebaseFirestore db,
    String uid,
  ) =>
      userDoc(db, uid).collection(FirestoreCollections.friends);

  static CollectionReference<Map<String, dynamic>> userFriendRequestsCol(
    FirebaseFirestore db,
    String uid,
  ) =>
      userDoc(db, uid).collection(FirestoreCollections.friendRequests);

  static CollectionReference<Map<String, dynamic>> userNotificationsCol(
    FirebaseFirestore db,
    String uid,
  ) =>
      userDoc(db, uid).collection(FirestoreCollections.notifications);

  static CollectionReference<Map<String, dynamic>> userSettingsCol(
    FirebaseFirestore db,
    String uid,
  ) =>
      userDoc(db, uid).collection(FirestoreCollections.settings);

  static DocumentReference<Map<String, dynamic>> userPreferencesDoc(
    FirebaseFirestore db,
    String uid,
  ) =>
      userSettingsCol(db, uid).doc(FirestoreDocIds.preferences);
}

