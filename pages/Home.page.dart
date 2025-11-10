import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:voyage_vs/menu/drawer.widget.dart';
import 'package:firebase_auth/firebase_auth.dart'; // 👈 Ajouté

class HomePage extends StatelessWidget {
  Future<void> _onDeconnexion(BuildContext context) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setBool('connecte', false);
    await FirebaseAuth.instance.signOut(); // 👈 Déconnexion Firebase
    Navigator.pushReplacementNamed(context, '/authentification');
  }

  final List<_MenuItem> menuItems = [
    _MenuItem('Météo', 'assets/meteo.png', '/meteo'),
    _MenuItem('Galerie', 'assets/gallerie.png', '/gallerie'),
    _MenuItem('Pays', 'assets/pays.png', '/pays'),
    _MenuItem('Contact', 'assets/contact.png', '/conatct'),
    _MenuItem('Paramètres', 'assets/parametres.png', '/parametre'),
    _MenuItem('Déconnexion', 'assets/deconnexion.png', null),
  ];

  @override
  Widget build(BuildContext context) {
    final String? userEmail = FirebaseAuth.instance.currentUser?.email; // 👈 Email récupéré

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            const Icon(Icons.explore, color: Colors.white),
            const SizedBox(width: 10),
            const Text(
              'Voyage VS',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const Spacer(),
            if (userEmail != null)
              Text(
                userEmail,
                style: const TextStyle(fontSize: 14, color: Colors.white),
              ),
          ],
        ),
        backgroundColor: Colors.indigo,
      ),
      drawer: MyDrawer(), // tu peux aussi passer `userEmail` à ce widget
      body: Container(
        padding: const EdgeInsets.all(16),
        color: Colors.grey[100],
        child: GridView.builder(
          itemCount: menuItems.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
            childAspectRatio: 0.9,
          ),
          itemBuilder: (context, index) {
            final item = menuItems[index];
            return _buildCard(context, item);
          },
        ),
      ),
    );
  }

  Widget _buildCard(BuildContext context, _MenuItem item) {
    return GestureDetector(
      onTap: () {
        if (item.route != null) {
          Navigator.pushNamed(context, item.route!);
        } else if (item.title == 'Déconnexion') {
          _onDeconnexion(context);
        }
      },
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        elevation: 4,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              item.imagePath,
              width: 60,
              height: 60,
            ),
            const SizedBox(height: 12),
            Text(
              item.title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MenuItem {
  final String title;
  final String imagePath;
  final String? route;

  _MenuItem(this.title, this.imagePath, this.route);
}
