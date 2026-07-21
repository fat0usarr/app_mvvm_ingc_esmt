import 'package:app_mvvm_ingc_esmt/utils/models/user_model.dart';
import 'package:app_mvvm_ingc_esmt/repository/user_repository.dart';
import 'package:app_mvvm_ingc_esmt/dto/user_dto.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class ApiUserRepository implements UserRepository {
  static const String _baseUrl = "https://jsonplaceholder.typicode.com/";
  @override
  Future<List<UserModel>> fetchAllUsers() async {
    List<UserModel> users = [];
    try {
      final response = await http.get(Uri.parse("${_baseUrl}users"));
      if (response.statusCode == 200) {
        print(response.body);

        final resultat = jsonDecode(response.body);

        List<Map<String, dynamic>> contenu = List<Map<String, dynamic>>.from(
          resultat,
        );

        users = contenu.map((utilisateurEnCours) {
          UserDto userDto = UserDto.fromJson(utilisateurEnCours);
          UserModel userModel = UserModel(
            identifiant: userDto.id,
            prenomNom: userDto.name,
            nomUtilisateur: userDto.username,
            emailUtilisateur: userDto.email,
          );
          return userModel;
        }).toList();
      } else {
        throw Exception("Erreur de chargement d'utilisateurs");
      }
    } catch (e) {
      print("Erreur de chargement:");
      rethrow;
    }
    return users;
  }

  @override
  Future<UserModel> fetchUser(int identifiant) {
    // Implementation for fetching a single user from API
    throw UnimplementedError();
  }

  @override
  Future<UserModel> updateUser(UserModel user) {
    // Implementation for updating a user in API
    throw UnimplementedError();
  }

  @override
  Future<UserModel> deleteUser(int identifiant) {
    // Implementation for deleting a user from API
    throw UnimplementedError();
  }
}
