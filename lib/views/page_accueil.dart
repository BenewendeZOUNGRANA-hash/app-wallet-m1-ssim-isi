import 'dart:convert';
import 'dart:nativewrappers/_internal/vm/lib/convert_patch.dart';

import 'package:app_2_ssim_wallet/components/drawer_perso.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class PageAccueil extends StatefulWidget {
  const PageAccueil({super.key});

  @override
  State<PageAccueil> createState() => _PageAccueilState();
}

class _PageAccueilState extends State<PageAccueil> {

  List<Map<String, dynamic>> utilisateurs = [];

  @override
  void initState() {
    super.initState();
    //Nous chargerons les utilisateurs depuis une source externe
    // Si on doit utiliser "await", la donction mère doit obligatoirement avoir "async"
    // Si on doit faire un appel asynchrône et on ne veut pas utiliser "async" au niveau de la fonction mère, au lieu d'utiliser "await",
    http.get(Uri.parse("https://jsonplaceholder.typicode.com/users")).then((response){
      //Traitement de la reponse
      if (response.statusCode == 200){
        print(response.body);
        var resultat = jsonDecode(response.body);
        utilisateurs = List<Map<String, dynamic>>.from(resultat);
        // pour relancer la methode build
        setState(() {  }); 
      } else {
        print("un problème est survenu : code: ${response.statusCode}");
      }

    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: DrawerPerso(),
      appBar: AppBar(title: Text("Accueil")),
      body: Center(
        child: ListView.builder(itemBuilder: (context, index) {
          return ListTile(
            leading: CircleAvatar(
              backgroundImage: NetworkImage("https://i.proavatar.cc/150?img=${utilisateurs[index]["email"]["id"]}"),
            ),
            title: Text(utilisateurs[index]["name"]),
            subtitle: Text(utilisateurs[index]["email"]),
          );
        },
        itemCount: utilisateurs.length,
        ),
      ),
    );
  }
}