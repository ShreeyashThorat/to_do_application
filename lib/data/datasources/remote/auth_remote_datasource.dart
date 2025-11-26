import 'package:firebase_auth/firebase_auth.dart';
import 'package:to_do_application/core/services/firebase_auth_service.dart';

class AuthRemoteDataSource {
  final FirebaseAuthService authService;

  AuthRemoteDataSource(this.authService);

  Future<User?> login(String email, String password) async {
    try {
      return await authService.signIn(email, password);
    } catch (e) {
      rethrow;
    }
  }

  Future<User?> register(String email, String password) async {
    try {
      return await authService.signUp(email, password);
    } catch (e) {
      rethrow;
    }
  }

  Future<void> logout() async {
    try {
      await authService.signOut();
    } catch (e) {
      rethrow;
    }
  }
}
