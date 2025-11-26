import 'package:firebase_auth/firebase_auth.dart';
import 'package:to_do_application/data/datasources/remote/auth_remote_datasource.dart';

class AuthRepository {
  final AuthRemoteDataSource remoteDataSource;

  AuthRepository(this.remoteDataSource);

  Future<User?> login(String email, String password) async {
    try {
      final user = await remoteDataSource.login(email, password);
      return user;
    } catch (e) {
      throw "Failed to login";
    }
  }

  Future<User?> register(String email, String password) async {
    try {
      final user = await remoteDataSource.register(email, password);
      return user;
    } catch (e) {
      throw "Failed to register";
    }
  }

  Future<void> logout() async {
    try {
      await remoteDataSource.logout();
    } catch (e) {
      throw "Failed to logout";
    }
  } 


  User? currentUser() {
    return remoteDataSource.authService.currentUser;
  }
}
