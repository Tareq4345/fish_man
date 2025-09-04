import 'package:fish_man/core/constants/hive_keys.dart';
import 'package:hive/hive.dart';

import '../models/user_model.dart';

abstract class AuthLocalDataSource {
  UserModel? getSavedUser();
  Future<void> saveUser(UserModel user);
  Future<void> clear();
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  final Box authBox;
  AuthLocalDataSourceImpl(this.authBox);

  @override
  UserModel? getSavedUser() {
    final data = authBox.get(HiveKeys.user);
    if (data is Map) {
      return UserModel.fromJson(Map<String, dynamic>.from(data));
    }
    return null;
  }

  @override
  Future<void> saveUser(UserModel user) async {
    await authBox.put(HiveKeys.user, user.toJson());
  }

  @override
  Future<void> clear() async {
    await authBox.delete(HiveKeys.user);
  }
}