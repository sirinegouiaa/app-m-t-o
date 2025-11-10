import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:voyage_vs/pages/PaysDetailsPage.dart';
import 'package:voyage_vs/pages/contact.page.dart';
import 'package:voyage_vs/pages/gallerie.details.dart';
import 'package:voyage_vs/pages/gallerie.page.dart';
import 'package:voyage_vs/pages/inscription.page.dart';
import 'package:voyage_vs/pages/Home.page.dart';
import 'package:voyage_vs/pages/Auth.page.dart';
import 'package:voyage_vs/pages/meteo.page.dart';
import 'package:voyage_vs/pages/parametres.page.dart';
import 'package:voyage_vs/pages/pays.page.dart';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'firebase_options.dart'; // 👈 NE PAS OUBLIER
import 'package:flutter/foundation.dart'; // 👈 Pour kIsWeb

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialisation conditionnelle
  if (kIsWeb) {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  } else {
    await Firebase.initializeApp();
  }

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {
        '/authentification': (context) => AuthentificationPage(),
        '/inscription': (context) => InscriptionPage(),
        '/home': (context) => HomePage(),
        '/conatct': (context) => contactPage(),
        '/gallerie': (context) => GaleriePage(),
        '/meteo': (context) => MeteoPage(),
        '/parametre': (context) => paramPage(),
        '/pays': (context) => PaysPage(),
        '/gallerie-details': (context) => const GallerieDetailsPage(),
        '/PaysDetailsPage': (context) => PaysDetailsPage(AutofillHints.countryName),
      },
      home: StreamBuilder<User?>(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, snapshot) {
          if (snapshot.hasData)
            return HomePage();
          else
            return AuthentificationPage();
        },
      ),
    );
  }
}
