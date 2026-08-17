// Represents a user in the application, integrating with Firebase Auth.
// This model includes basic user information from Firebase and additional optional fields.
import 'package:firebase_auth/firebase_auth.dart' as fb_auth;

class User {
  /// Unique identifier for the user, provided by Firebase Auth.
  final String uid;

  /// User's email address, if available.
  final String? email;

  /// User's phone number, if available.
  final String? phoneNumber;

  /// User's display name, if set in Firebase Auth.
  final String? displayName;

  /// URL to the user's profile photo, if available.
  final String? photoURL;

  /// Constructor for creating a User instance.
  /// [uid] is required as it's the primary identifier.
  /// Other fields are optional and can be null.
  User({
    required this.uid,
    this.email,
    this.phoneNumber,
    this.displayName,
    this.photoURL,
  });

  /// Factory constructor to create a User from a Firebase User object.
  /// This is used to convert Firebase Auth user data into our app's User model.
  factory User.fromFirebase(fb_auth.User fbUser) {
    return User(
      uid: fbUser.uid,
      email: fbUser.email,
      phoneNumber: fbUser.phoneNumber,
      displayName: fbUser.displayName,
      photoURL: fbUser.photoURL,
    );
  }

  /// Converts the User object to a JSON map for storage in Firestore or other databases.
  /// Useful for persisting user data beyond Firebase Auth.
  Map<String, dynamic> toJson() {
    return {
      'uid': uid,
      'email': email,
      'phoneNumber': phoneNumber,
      'displayName': displayName,
      'photoURL': photoURL,
    };
  }

  /// Factory constructor to create a User from a JSON map.
  /// This is used when retrieving user data from Firestore or other storage.
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      uid: json['uid'] as String,
      email: json['email'] as String?,
      phoneNumber: json['phoneNumber'] as String?,
      displayName: json['displayName'] as String?,
      photoURL: json['photoURL'] as String?,
    );
  }
}
