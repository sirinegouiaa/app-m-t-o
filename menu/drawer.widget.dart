import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

late SharedPreferences prefs;

class MyDrawer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
                gradient: LinearGradient(colors: [Colors.white, Colors.blue])),
            child: Center(
              child: CircleAvatar(
                backgroundImage: AssetImage("images/img.jpg"),
                radius: 80,
              ),
            ),
          ),
          // Accueil
          ListTile(
            title: Text('Accueil', style: TextStyle(fontSize: 22)),
            leading: Icon(Icons.home, color: Colors.blue),
            trailing: Icon(Icons.arrow_right, color: Colors.blue),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, "/home");
            },
          ),
          // Météo
          ListTile(
            title: Text('Météo', style: TextStyle(fontSize: 22)),
            leading: Icon(Icons.wb_sunny, color: Colors.blue),
            trailing: Icon(Icons.arrow_right, color: Colors.blue),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/meteo');
            },
          ),
          // Pays
          ListTile(
            title: Text('Pays', style: TextStyle(fontSize: 22)),
            leading: Icon(Icons.location_city, color: Colors.blue),
            trailing: Icon(Icons.arrow_right, color: Colors.blue),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/pays');
            },
          ),
          // Paramètres
          ListTile(
            title: Text('Paramètres', style: TextStyle(fontSize: 22)),
            leading: Icon(Icons.settings, color: Colors.blue),
            trailing: Icon(Icons.arrow_right, color: Colors.blue),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/parametres');
            },
          ),
          // Galerie
          ListTile(
            title: Text('Galerie', style: TextStyle(fontSize: 22)),
            leading: Icon(Icons.photo_album, color: Colors.blue),
            trailing: Icon(Icons.arrow_right, color: Colors.blue),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/gallerie');
            },
          ),
          // Contact
          ListTile(
            title: Text('Contact', style: TextStyle(fontSize: 22)),
            leading: Icon(Icons.contact_mail, color: Colors.blue),
            trailing: Icon(Icons.arrow_right, color: Colors.blue),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/contact');
            },
          ),
          //Déconnexion
          ListTile(
            title: Text('Déconnexion', style: TextStyle(fontSize: 22)),
            leading: Icon(Icons.logout, color: Colors.blue),
            onTap: () async {
              prefs = await SharedPreferences.getInstance();
              prefs.setBool("connecte", false);
              Navigator.pushNamedAndRemoveUntil(
                  context, '/authentification', (route) => false);
            },
          ),
          //Divider(height: 4, color: Colors.blue), hethy nejem nzidha bin les ListTile taameli ligne de separation ama ena ma 3ejbetnich
        ],
      ),
    );
  }
}