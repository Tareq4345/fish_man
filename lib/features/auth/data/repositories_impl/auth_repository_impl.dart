import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../data_sources/auth_local_data_source.dart';
import '../data_sources/auth_remote_data_source.dart';
import '../models/user_model.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remote;
  final AuthLocalDataSource local;

  AuthRepositoryImpl({required this.remote, required this.local});

  @override
  Future<UserEntity> login({
    required String email,
    required String password,
  }) async {
    final UserModel user = await remote.login(email, password);
    await local.saveUser(user);
    return user;
  }

  @override
  Future<UserEntity> register({
    required String name,
    required String email,
    required String password,
  }) async {
    final UserModel user = await remote.register(name, email, password);
    await local.saveUser(user);
    return user;
  }

  @override
  Future<void> logout() => local.clear();

  @override
  UserEntity? getSavedUser() => local.getSavedUser();
}
