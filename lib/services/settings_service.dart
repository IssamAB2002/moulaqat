import 'package:cloud_firestore/cloud_firestore.dart';

import 'firestore_paths.dart';

class SettingsService {
  SettingsService({FirebaseFirestore? db}) : _db = db ?? FirebaseFirestore.instance;

  final FirebaseFirestore _db;

  Stream<DocumentSnapshot<Map<String, dynamic>>> streamPreferences(String uid) {
    return FirestorePaths.userPreferencesDoc(_db, uid).snapshots();
  }

  Future<void> updatePreferences({
    required String uid,
    bool? notificationsEnabled,
    bool? emailNotifications,
    bool? pushNotifications,
    bool? eventReminders,
    bool? darkMode,
    bool? locationServices,
    String? language,
  }) async {
    final data = <String, dynamic>{
      'updatedAt': FieldValue.serverTimestamp(),
    };

    if (notificationsEnabled != null) data['notificationsEnabled'] = notificationsEnabled;
    if (emailNotifications != null) data['emailNotifications'] = emailNotifications;
    if (pushNotifications != null) data['pushNotifications'] = pushNotifications;
    if (eventReminders != null) data['eventReminders'] = eventReminders;
    if (darkMode != null) data['darkMode'] = darkMode;
    if (locationServices != null) data['locationServices'] = locationServices;
    if (language != null) data['language'] = language;

    await FirestorePaths.userPreferencesDoc(_db, uid).set(data, SetOptions(merge: true));
  }
}

