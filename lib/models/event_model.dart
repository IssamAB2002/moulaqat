// Represents an event in the application.
// This model includes event details for storage in Firestore.
import 'package:cloud_firestore/cloud_firestore.dart';

class Event {
  /// Unique identifier for the event.
  final String id;

  /// Event title.
  final String title;

  /// Event description, if available.
  final String? description;

  /// Event category (e.g., Camping, Picnic).
  final String category;

  /// Event location.
  final String location;

  /// Event date and time.
  final DateTime date;

  /// UID of the user who created the event.
  final String createdBy;

  /// List of UIDs of attendees.
  final List<String>? attendees;

  /// List of required supplies.
  final List<String>? supplies;

  /// Maximum number of attendees.
  final int? maxAttendees;

  /// Whether the event is public.
  final bool isPublic;

  /// Event creation timestamp.
  final DateTime createdAt;

  /// Last update timestamp.
  final DateTime? updatedAt;

  /// Constructor for creating an Event instance.
  /// [id], [title], [category], [location], [date], [createdBy], [createdAt] are required.
  /// Other fields are optional and can be null.
  Event({
    required this.id,
    required this.title,
    this.description,
    required this.category,
    required this.location,
    required this.date,
    required this.createdBy,
    this.attendees,
    this.supplies,
    this.maxAttendees,
    this.isPublic = true,
    required this.createdAt,
    this.updatedAt,
  });

  /// Converts the Event object to a JSON map for storage in Firestore.
  /// Useful for persisting event data.
  Map<String, dynamic> toFirestore() {
    return {
      'title': title,
      'description': description,
      'category': category,
      'location': location,
      'date': Timestamp.fromDate(date),
      'createdBy': createdBy,
      'attendees': attendees,
      'supplies': supplies,
      'maxAttendees': maxAttendees,
      'isPublic': isPublic,
      'createdAt': Timestamp.fromDate(createdAt),
      'updatedAt': updatedAt != null ? Timestamp.fromDate(updatedAt!) : null,
    };
  }

  static DateTime _readDate(dynamic value) {
    if (value is Timestamp) return value.toDate();
    if (value is DateTime) return value;
    if (value is String) return DateTime.parse(value);
    throw ArgumentError('Unsupported date type: ${value.runtimeType}');
  }

  factory Event.fromDoc(DocumentSnapshot<Map<String, dynamic>> doc) {
    final json = doc.data();
    if (json == null) {
      throw StateError('Event doc ${doc.reference.path} has no data');
    }
    return Event(
      id: doc.id,
      title: json['title'] as String,
      description: json['description'] as String?,
      category: json['category'] as String,
      location: json['location'] as String,
      date: _readDate(json['date']),
      createdBy: json['createdBy'] as String,
      attendees: (json['attendees'] as List<dynamic>?)?.cast<String>(),
      supplies: (json['supplies'] as List<dynamic>?)?.cast<String>(),
      maxAttendees: json['maxAttendees'] as int?,
      isPublic: json['isPublic'] as bool? ?? true,
      createdAt: _readDate(json['createdAt']),
      updatedAt: json['updatedAt'] != null ? _readDate(json['updatedAt']) : null,
    );
  }

  /// Legacy JSON helpers (strings instead of Timestamps).
  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'description': description,
        'category': category,
        'location': location,
        'date': date.toIso8601String(),
        'createdBy': createdBy,
        'attendees': attendees,
        'supplies': supplies,
        'maxAttendees': maxAttendees,
        'isPublic': isPublic,
        'createdAt': createdAt.toIso8601String(),
        'updatedAt': updatedAt?.toIso8601String(),
      };

  factory Event.fromJson(Map<String, dynamic> json) => Event(
        id: json['id'] as String,
        title: json['title'] as String,
        description: json['description'] as String?,
        category: json['category'] as String,
        location: json['location'] as String,
        date: DateTime.parse(json['date'] as String),
        createdBy: json['createdBy'] as String,
        attendees: (json['attendees'] as List<dynamic>?)?.cast<String>(),
        supplies: (json['supplies'] as List<dynamic>?)?.cast<String>(),
        maxAttendees: json['maxAttendees'] as int?,
        isPublic: json['isPublic'] as bool? ?? true,
        createdAt: DateTime.parse(json['createdAt'] as String),
        updatedAt: json['updatedAt'] != null ? DateTime.parse(json['updatedAt'] as String) : null,
      );
}
