import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../../../core/exceptions.dart';

class StorageService {
  final FlutterSecureStorage _storage;

  StorageService() : _storage = const FlutterSecureStorage();

  Future<void> storeToken(String token) async {
    try {
      await _storage.write(key: 'auth_token', value: token);
    } catch (e) {
      throw CacheException('Failed to store token: ${e.toString()}');
    }
  }

  Future<String?> getToken() async {
    try {
      return await _storage.read(key: 'auth_token');
    } catch (e) {
      throw CacheException('Failed to retrieve token: ${e.toString()}');
    }
  }

  Future<void> deleteToken() async {
    try {
      await _storage.delete(key: 'auth_token');
    } catch (e) {
      throw CacheException('Failed to delete token: ${e.toString()}');
    }
  }

  Future<void> storeUserData(String userData) async {
    try {
      await _storage.write(key: 'user_data', value: userData);
    } catch (e) {
      throw CacheException('Failed to store user data: ${e.toString()}');
    }
  }

  Future<String?> getUserData() async {
    try {
      return await _storage.read(key: 'user_data');
    } catch (e) {
      throw CacheException('Failed to retrieve user data: ${e.toString()}');
    }
  }

  Future<void> deleteUserData() async {
    try {
      await _storage.delete(key: 'user_data');
    } catch (e) {
      throw CacheException('Failed to delete user data: ${e.toString()}');
    }
  }

  Future<void> clearAll() async {
    try {
      await _storage.deleteAll();
    } catch (e) {
      throw CacheException('Failed to clear storage: ${e.toString()}');
    }
  }
}
