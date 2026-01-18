import 'package:app_2_ssim_wallet/components/drawer_perso.dart';
import 'package:flutter/material.dart';

class PageCompteur extends StatefulWidget { // Le statefulWidget est un widget qui a deux classes (Classe principale et classe d'etat)
  const PageCompteur({super.key});

  @override
  State<PageCompteur> createState() => _PageCompteurState();
}

class _PageCompteurState extends State<PageCompteur> {
  int _Val = 0;

  @override
  Widget build(BuildContext context) { //La methode build permet de construire la page
  print("Construction de la page de compteur");


    return Scaffold(
      drawer: DrawerPerso(), //DrawerPerso est appelé dans ce cas un "Composant réutilisable"
      appBar: AppBar(title: Text("Compteur")),
      body: Center(child: SafeArea(
        bottom: true,
        child: Container(
          width: MediaQuery.of(context).size.width,
          margin: EdgeInsets.all(10),
        decoration: BoxDecoration(
          border: Border.all(
            color: Theme.of(context).colorScheme.primary,
          width: 3
          ),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("$_Val",
            style: Theme.of(context).textTheme.headlineLarge),
            Text("Cliquer sur le boton 'plus' pour incrémenter"),
          ],
        ),
        ),
      ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: (){
          print("Ajout d'une valeur ");
          _Val++;
          setState(() {}); //Utilisé pour relancer la methode Build dans un statefulwidget
          print("La valeur est : $_Val");
        }, 
      child: Icon(Icons.add),
      ),
    );
  }
}