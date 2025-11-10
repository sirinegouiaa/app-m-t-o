import 'package:flutter/material.dart';
import 'package:voyage_vs/menu/drawer.widget.dart';
class contactPage extends StatelessWidget {
  const contactPage ({super.key});

  @override
    Widget build(BuildContext context) {
      return Scaffold(
        appBar: AppBar(
          title: Text('Page contact'),
          backgroundColor: Colors.blueAccent,
        ),

        body: Center(
          child: Text('Bienvenue sur la page de contact !'),
        ),
      );
    }
  }

