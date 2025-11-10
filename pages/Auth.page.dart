import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthentificationPage extends StatefulWidget {
  @override
  _AuthentificationPageState createState() => _AuthentificationPageState();
}

class _AuthentificationPageState extends State<AuthentificationPage> {
  TextEditingController txtLogin = TextEditingController();
  TextEditingController txtPassword = TextEditingController();
  late SharedPreferences prefs;

  @override
  void initState() {
    super.initState();
    _loadPrefs();
  }

  Future<void> _loadPrefs() async {
    prefs = await SharedPreferences.getInstance();
  }

  Future<void> _onAuthentifier() async {
    if (txtLogin.text.isEmpty || txtPassword.text.isEmpty) {
      const snackBar = SnackBar(content: Text("Veuillez remplir tous les champs"));
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
      return;
    }

    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: txtLogin.text,
        password: txtPassword.text,
      );

      // Enregistrer l'état de connexion
      prefs.setBool("connecte", true);
      prefs.setString("login", txtLogin.text);

      if (mounted) {
        Navigator.pushReplacementNamed(context, '/home');
      }
    } on FirebaseAuthException catch (e) {
      if (!mounted) return;

      String errorMessage = "Erreur d'authentification";

      if (e.code == 'user-not-found') {
        errorMessage = "Aucun utilisateur trouvé pour cet email.";
      } else if (e.code == 'wrong-password') {
        errorMessage = "Mot de passe incorrect.";
      } else if (e.code == 'invalid-credential') {
        errorMessage = "Identifiants invalides.";
      }

      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(errorMessage))
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(e.toString()))
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Page Authentification"),
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: txtLogin,
              decoration: InputDecoration(labelText: "Identifiant"),
            ),
            SizedBox(height: 10),
            TextField(
              controller: txtPassword,
              obscureText: true,
              decoration: InputDecoration(labelText: "Mot de passe"),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                await _onAuthentifier(); // Appelle la fonction sans paramètre
              },
              child: Text("Connexion"),
            ),
            TextButton(
              onPressed: () {
                Navigator.pushReplacementNamed(context, '/inscription');
              },
              child: Text("Nouvel Utilisateur"),
            ),
          ],
        ),
      ),
    );
  }
}