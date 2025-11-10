import 'package:flutter/material.dart';
import 'package:voyage_vs/menu/drawer.widget.dart';
import 'package:voyage_vs/pages/meteo.details.dart';

final TextEditingController txt_ville = TextEditingController();

class MeteoPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: MyDrawer(),
      appBar: AppBar(
        title: const Text('Météo'),
        backgroundColor: Colors.blueAccent,
        elevation: 0,
      ),
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.blueAccent, Colors.lightBlueAccent],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Icon(Icons.wb_sunny_rounded, size: 80, color: Colors.white),
              const SizedBox(height: 20),
              Text(
                "Recherchez la météo",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(height: 30),
              TextFormField(
                controller: txt_ville,
                style: TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white.withOpacity(0.2),
                  labelText: 'Ville',
                  labelStyle: TextStyle(color: Colors.white),
                  hintText: 'Entrez le nom de la ville',
                  hintStyle: TextStyle(color: Colors.white70),
                  prefixIcon: Icon(Icons.location_city, color: Colors.white),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30.0),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () => _onGetMeteoDetails(context),
                  icon: Icon(Icons.search),
                  label: const Text("Chercher"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.blueAccent,
                    padding: EdgeInsets.symmetric(vertical: 16),
                    textStyle: TextStyle(fontSize: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30.0),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _onGetMeteoDetails(BuildContext context) {
    String v = txt_ville.text.trim();
    if (v.isNotEmpty) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => MeteoDetailsPage(v)),
      );
      txt_ville.clear();
    } else {
      // Affiche une alerte si le champ est vide
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Veuillez entrer un nom de ville'),
          backgroundColor: Colors.redAccent,
        ),
      );
    }
  }
}
