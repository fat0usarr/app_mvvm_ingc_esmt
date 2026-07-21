import 'package:app_mvvm_ingc_esmt/utils/models/user_model.dart';
import 'package:app_mvvm_ingc_esmt/repository/user_repository.dart';

class FirestoreUserRepository implements UserRepository {
  @override
  Future<List<UserModel>> fetchAllUsers() {
    // Implementation for fetching all users from Firestore
    throw UnimplementedError();
  }

  @override
  Future<UserModel> fetchUser(int identifiant) {
    // Implementation for fetching a single user from Firestore
    throw UnimplementedError();
  }

  @override
  Future<UserModel> updateUser(UserModel user) {
    // Implementation for updating a user in Firestore
    throw UnimplementedError();
  }

  @override
  Future<UserModel> deleteUser(int identifiant) {
    // Implementation for deleting a user from Firestore
    throw UnimplementedError();
  }
}
