import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'app.dart';
import "package:firebase_core/firebase_core.dart";
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  if (kDebugMode) debugPrint('Flutter App initialized');
  if (kDebugMode) debugPrint('Firebase is being initialized...');
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  if (kDebugMode) debugPrint('Firebase initialized');
  if (kDebugMode) debugPrint('Running app...');
  runApp(const MyApp());
}
