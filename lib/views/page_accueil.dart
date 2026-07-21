import 'package:app_mvvm_ingc_esmt/app_state.dart';
import 'package:app_mvvm_ingc_esmt/repository/api_user_repository.dart';
import 'package:app_mvvm_ingc_esmt/view_models/user_view_model.dart';
import 'package:flutter/material.dart';

class PageAccueil extends StatefulWidget {
  const PageAccueil({super.key});

  @override
  State<PageAccueil> createState() => _PageAccueilState();
}

class _PageAccueilState extends State<PageAccueil> {
  late UserViewModel _uvm;

  @override
  void initState() {
    super.initState();
    _uvm = UserViewModel(ApiUserRepository());
    _recupreUsers();
  }

  Future<void> _recupreUsers() async {
    setState(() {});
    await _uvm.chargementUtilisateurs();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Page d'accueil"),
        actions: [
          IconButton(
            onPressed: () {
              print("Passe en mode clair");
              AppState().themeChoisi = ThemeMode.light;
              AppState().update(() {});
            },
            icon: const Icon(Icons.light_mode),
          ),
          IconButton(
            onPressed: () {
              print("Passer en mode sombre");
              AppState().themeChoisi = ThemeMode.dark;
              AppState().update(() {});
            },
            icon: const Icon(Icons.dark_mode),
          ),
        ],
      ),
      body: Center(child: _buildBody(context)),
    );
  }

  Widget _buildBody(BuildContext context) {
    if (_uvm.isLoading) {
      return const CircularProgressIndicator();
    }

    if (_uvm.erreur != null) {
      return Text(
        "Une erreur est survenue: ${_uvm.erreur}",
        style: TextStyle(color: Theme.of(context).colorScheme.error),
      );
    }

    if (_uvm.utilisateurs.isEmpty) {
      return const Text("Aucun utilisateur trouvé.");
    }

    return ListView.separated(
      itemCount: _uvm.utilisateurs.length,
      separatorBuilder: (context, index) => const Divider(height: 3),
      itemBuilder: (context, index) {
        final utilisateur = _uvm.utilisateurs[index];
        return ListTile(
          title: Text(utilisateur.prenomNom),
          subtitle: Text(utilisateur.emailUtilisateur),
          leading: CircleAvatar(
            radius: 40,
            backgroundImage: NetworkImage(
              "https://i.pravatar.com/160?img=${utilisateur.identifiants}",
            ),
          ),
        );
      },
    );
  }
}
