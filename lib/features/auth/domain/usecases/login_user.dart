import 'package:fish_man/features/auth/domain/entities/user_entity.dart';
import 'package:fish_man/features/auth/domain/repositories/auth_repository.dart';

class LoginUser {
  final AuthRepository repo;
  LoginUser(this.repo);
  Future<UserEntity> call(String email, String password) =>
      repo.login(email: email, password: password);
}
