import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:to_do_application/core/services/firebase_auth_service.dart';
import 'package:to_do_application/data/datasources/remote/auth_remote_datasource.dart';
import 'package:to_do_application/data/repositories/auth_repository.dart';
import 'package:to_do_application/features/auth/viewmodel/auth_viewmodel.dart';

final firebaseAuthServiceProvider = Provider<FirebaseAuthService>((ref) {
  return FirebaseAuthService();
});

final authRemoteDataSourceProvider = Provider<AuthRemoteDataSource>((ref) {
  final service = ref.read(firebaseAuthServiceProvider);
  return AuthRemoteDataSource(service);
});

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final datasource = ref.read(authRemoteDataSourceProvider);
  return AuthRepository(datasource);
});

final authProvider = StateNotifierProvider<AuthViewModel, AuthState>((
  ref,
) {
  final repo = ref.read(authRepositoryProvider);
  return AuthViewModel(repo);
});
