import 'package:flutter/material.dart';
import 'package:voyage_vs/menu/drawer.widget.dart';
class paramPage extends StatelessWidget {
  const paramPage  ({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Page parametre'),
        backgroundColor: Colors.blueAccent,
      ),

      body: Center(
        child: Text('Bienvenue sur la page de parameter !'),
      ),
    );
  }
}

