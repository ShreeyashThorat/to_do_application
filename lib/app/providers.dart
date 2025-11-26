import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sqflite/sqflite.dart';
import 'package:to_do_application/core/services/local_db_service.dart';
import 'package:to_do_application/features/auth/providers/auth_providers.dart';

final firebaseInitProvider = FutureProvider<FirebaseApp>((ref) async {
  try {
    return await Firebase.initializeApp();
  } catch (e) {
    throw Exception("Firebase Init Failed: $e");
  }
});

final databaseInitProvider = FutureProvider<Database>((ref) async {
  try {
    final db = await LocalDBService.instance.database;
    return db;
  } catch (e) {
    throw Exception("Database Init Failed: $e");
  }
});

final currentUserProvider = Provider((ref) {
  final service = ref.read(firebaseAuthServiceProvider);
  return service.currentUser;
});
