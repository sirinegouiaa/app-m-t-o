import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:voyage_vs/Menu/drawer.widget.dart';

class GaleriePage extends StatefulWidget {
  const GaleriePage({Key? key}) : super(key: key);

  @override
  State<GaleriePage> createState() => _GaleriePageState();
}

class _GaleriePageState extends State<GaleriePage> {
  final TextEditingController _controller = TextEditingController();
  bool _isLoading = false;

  Future<void> _onDeconnexion(BuildContext context) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setBool('connecte', false);
    Navigator.pushReplacementNamed(context, '/authentification');
  }

  void _onGetGallerieDetails() {
    final saisie = _controller.text.trim();
    if (saisie.isNotEmpty) {
      setState(() => _isLoading = true);

      // Simuler un chargement
      Future.delayed(const Duration(milliseconds: 500), () {
        setState(() => _isLoading = false);
        Navigator.pushNamed(
          context,
          '/gallerie-details',
          arguments: saisie,
        );
      });
    } else {
      // Afficher une erreur si le champ est vide
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Veuillez saisir un terme de recherche'),
          backgroundColor: Colors.redAccent,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          margin: EdgeInsets.all(12),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    // Utiliser le thème pour une cohérence visuelle
    final colorScheme = Theme.of(context).colorScheme;
    final primaryColor = Colors.indigo;
    final secondaryColor = Colors.indigoAccent;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        centerTitle: true,
        title: const Text(
          'Galerie',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            letterSpacing: 1.2,
          ),
        ),
        backgroundColor: primaryColor,
        elevation: 0,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout_rounded),
            tooltip: 'Déconnexion',
            onPressed: () => _onDeconnexion(context),
          ),
        ],
      ),
      drawer: MyDrawer(),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              primaryColor.withOpacity(0.1),
              Colors.white,
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24.0, 16.0, 24.0, 24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Image avec effet d'ombre
                  Container(

                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(18),

                    ),

                  ),

                  const SizedBox(height: 32),

                  // Titre avec animation subtile
                  TweenAnimationBuilder<double>(
                    tween: Tween<double>(begin: 0, end: 1),
                    duration: const Duration(milliseconds: 800),
                    curve: Curves.easeOutCubic,
                    builder: (context, value, child) {
                      return Opacity(
                        opacity: value,
                        child: Transform.translate(
                          offset: Offset(0, 20 * (1 - value)),
                          child: child,
                        ),
                      );
                    },
                    child: Text(
                      'Explorez Notre Galerie',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: primaryColor,
                        letterSpacing: 0.5,
                        height: 1.2,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),

                  const SizedBox(height: 12),

                  // Sous-titre explicatif
                  Text(
                    'Découvrez nos plus belles collections et trouvez l\'inspiration pour votre prochain voyage',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[700],
                      height: 1.4,
                    ),
                    textAlign: TextAlign.center,
                  ),

                  const SizedBox(height: 36),

                  // Champ de recherche amélioré
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: primaryColor.withOpacity(0.1),
                          spreadRadius: 1,
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: TextField(
                      controller: _controller,
                      onSubmitted: (_) => _onGetGallerieDetails(),
                      decoration: InputDecoration(
                        hintText: 'Rechercher une destination...',
                        prefixIcon: Icon(Icons.search, color: secondaryColor),
                        suffixIcon: IconButton(
                          icon: Icon(Icons.clear, color: Colors.grey[400]),
                          onPressed: () => _controller.clear(),
                        ),
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide.none,
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide(color: secondaryColor, width: 2),
                        ),
                        contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
                      ),
                      style: TextStyle(fontSize: 16),
                      cursorColor: secondaryColor,
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Bouton de recherche amélioré
                  SizedBox(
                    height: 56,
                    child: ElevatedButton(
                      onPressed: _isLoading ? null : _onGetGallerieDetails,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryColor,
                        foregroundColor: Colors.white,
                        elevation: 4,
                        shadowColor: primaryColor.withOpacity(0.4),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      child: _isLoading
                          ? const SizedBox(
                        width: 24,
                        height: 24,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2.5,
                        ),
                      )
                          : Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.travel_explore, size: 22),
                          const SizedBox(width: 12),
                          const Text(
                            'Explorer',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 0.8,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 36),

                  // Catégories populaires (fonctionnalité additionnelle)
                  Text(
                    'Catégories populaires',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: primaryColor,
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Chips de catégories
                  Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: [
                      _buildCategoryChip('Plages', Icons.beach_access),
                      _buildCategoryChip('Montagne', Icons.landscape),
                      _buildCategoryChip('Ville', Icons.location_city),
                      _buildCategoryChip('Nature', Icons.park),
                      _buildCategoryChip('Culture', Icons.museum),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryChip(String label, IconData icon) {
    return ActionChip(
      avatar: Icon(icon, size: 18, color: Colors.indigo),
      label: Text(label),
      backgroundColor: Colors.white,
      side: BorderSide(color: Colors.indigo.withOpacity(0.3)),
      elevation: 2,
      shadowColor: Colors.indigoAccent.withOpacity(0.1),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      onPressed: () {
        _controller.text = label;
      },
    );
  }
}