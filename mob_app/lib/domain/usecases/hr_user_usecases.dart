import '../entities/hr_user.dart';
import '../repositories/hr_user_repository.dart';

class GetUsersUseCase {
  final UserRepository _repository;

  GetUsersUseCase(this._repository);

  Future<List<HRUserEntity>> execute() async {
    return await _repository.getUsers();
  }
}

class GetUserUseCase {
  final UserRepository _repository;

  GetUserUseCase(this._repository);

  Future<HRUserEntity> execute(int userId) async {
    if (userId <= 0) {
      throw ArgumentError('Invalid user ID');
    }
    return await _repository.getUser(userId);
  }
}

class CreateUserUseCase {
  final UserRepository _repository;

  CreateUserUseCase(this._repository);

  Future<HRUserEntity> execute(CreateUserParams params) async {
    if (params.username.trim().isEmpty) {
      throw ArgumentError('Username is required');
    }
    if (params.firstName.trim().isEmpty || params.lastName.trim().isEmpty) {
      throw ArgumentError('First name and last name are required');
    }
    if (params.email.trim().isEmpty || !params.email.contains('@')) {
      throw ArgumentError('Valid email is required');
    }
    if (params.password.trim().isEmpty || params.password.length < 6) {
      throw ArgumentError('Password must be at least 6 characters');
    }

    return await _repository.createUser(params);
  }
}

class UpdateUserUseCase {
  final UserRepository _repository;

  UpdateUserUseCase(this._repository);

  Future<HRUserEntity> execute(int userId, UpdateUserParams params) async {
    if (userId <= 0) {
      throw ArgumentError('Invalid user ID');
    }
    if (params.username.trim().isEmpty) {
      throw ArgumentError('Username is required');
    }
    if (params.firstName.trim().isEmpty || params.lastName.trim().isEmpty) {
      throw ArgumentError('First name and last name are required');
    }
    if (params.email.trim().isEmpty || !params.email.contains('@')) {
      throw ArgumentError('Valid email is required');
    }

    return await _repository.updateUser(userId, params);
  }
}

class DeleteUserUseCase {
  final UserRepository _repository;

  DeleteUserUseCase(this._repository);

  Future<void> execute(int userId) async {
    if (userId <= 0) {
      throw ArgumentError('Invalid user ID');
    }
    return await _repository.deleteUser(userId);
  }
}
