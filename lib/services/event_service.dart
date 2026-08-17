import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/event_model.dart';
import 'firestore_paths.dart';

class EventService {
  EventService({FirebaseFirestore? db}) : _db = db ?? FirebaseFirestore.instance;

  final FirebaseFirestore _db;

  Stream<List<Event>> streamPublicEvents({int limit = 50}) {
    return FirestorePaths.eventsCol(_db)
        .where('isPublic', isEqualTo: true)
        .orderBy('date')
        .limit(limit)
        .snapshots()
        .map((snapshot) => snapshot.docs.map(Event.fromDoc).toList());
  }

  Stream<List<Event>> streamUserEvents({required String uid, int limit = 50}) {
    return FirestorePaths.eventsCol(_db)
        .where('createdBy', isEqualTo: uid)
        .orderBy('date')
        .limit(limit)
        .snapshots()
        .map((snapshot) => snapshot.docs.map(Event.fromDoc).toList());
  }

  Future<Event?> getEvent(String eventId) async {
    final doc = await FirestorePaths.eventDoc(_db, eventId).get();
    if (!doc.exists) return null;
    return Event.fromDoc(doc);
  }

  Future<Event> createEvent({
    required String title,
    String? description,
    required String category,
    required String location,
    required DateTime date,
    required String createdBy,
    List<String>? attendees,
    List<String>? supplies,
    int? maxAttendees,
    bool isPublic = true,
  }) async {
    final ref = FirestorePaths.eventsCol(_db).doc();

    final now = FieldValue.serverTimestamp();
    await ref.set({
      'title': title,
      'description': description,
      'category': category,
      'location': location,
      'date': Timestamp.fromDate(date),
      'createdBy': createdBy,
      'attendees': attendees ?? <String>[],
      'supplies': supplies ?? <String>[],
      'maxAttendees': maxAttendees,
      'isPublic': isPublic,
      'createdAt': now,
      'updatedAt': now,
    });

    final created = await ref.get();
    return Event.fromDoc(created);
  }

  Future<void> updateEvent({
    required String eventId,
    String? title,
    String? description,
    String? category,
    String? location,
    DateTime? date,
    List<String>? attendees,
    List<String>? supplies,
    int? maxAttendees,
    bool? isPublic,
  }) async {
    final data = <String, dynamic>{
      'updatedAt': FieldValue.serverTimestamp(),
    };

    if (title != null) data['title'] = title;
    if (description != null) data['description'] = description;
    if (category != null) data['category'] = category;
    if (location != null) data['location'] = location;
    if (date != null) data['date'] = Timestamp.fromDate(date);
    if (attendees != null) data['attendees'] = attendees;
    if (supplies != null) data['supplies'] = supplies;
    if (maxAttendees != null) data['maxAttendees'] = maxAttendees;
    if (isPublic != null) data['isPublic'] = isPublic;

    await FirestorePaths.eventDoc(_db, eventId).update(data);
  }

  Future<void> deleteEvent(String eventId) async {
    await FirestorePaths.eventDoc(_db, eventId).delete();
  }

  Future<void> joinEvent({required String eventId, required String uid}) async {
    await FirestorePaths.eventDoc(_db, eventId).update({
      'attendees': FieldValue.arrayUnion([uid]),
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }
}
