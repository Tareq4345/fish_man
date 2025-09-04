import '../entities/user_entity.dart';
import '../repositories/auth_repository.dart';

class RegisterUser {
  final AuthRepository repo;
  RegisterUser(this.repo);
  Future<UserEntity> call(String name, String email, String password) =>
      repo.register(name: name, email: email, password: password);
}