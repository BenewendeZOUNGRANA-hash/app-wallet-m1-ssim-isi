import 'package:flutter/material.dart';

class DrawerPerso extends StatelessWidget {
  const DrawerPerso({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          //Entête
          SizedBox(
            height: 100,
            child: DrawerHeader(child: Text("Menu"))),
          //Corps
          ListTile(
            tileColor: Theme.of(context).colorScheme.primary,
            title: Text("Accueil"),
            leading: Icon(Icons.countertops),
            trailing: Icon(Icons.chevron_right),
            onTap: (){
              print("Navigation vers la page d'accueil");
              Navigator.pushNamedAndRemoveUntil(
                context,
                '/page-accueil',
                (predicate)=> false);
            },
          ),
          SizedBox(height: 20,)
        ],
      ),
    );
  }
}