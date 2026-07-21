import 'package:app_mvvm_ingc_esmt/repository/user_repository.dart';
import 'package:app_mvvm_ingc_esmt/utils/models/user_model.dart';

class UserViewModel {
  final UserRepository repository;

  UserViewModel(this.repository);

  List<UserModel> utilisateurs = [];

  String? erreur;

  bool isLoading = false;

  Future<void> chargementUtilisateurs() async {
    erreur = null;
    isLoading = true;
    try {
      utilisateurs = await repository.fetchAllUsers();
    } catch (e) {
      erreur = e.toString();
    } finally {
      isLoading = false;
    }
  }
}
