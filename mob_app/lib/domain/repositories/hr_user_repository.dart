import '../entities/hr_user.dart';

abstract class UserRepository {
  Future<List<HRUserEntity>> getUsers();
  Future<HRUserEntity> getUser(int userId);
  Future<HRUserEntity> createUser(CreateUserParams params);
  Future<HRUserEntity> updateUser(int userId, UpdateUserParams params);
  Future<void> deleteUser(int userId);
}
