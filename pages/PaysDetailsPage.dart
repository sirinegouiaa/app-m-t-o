import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class PaysDetailsPage extends StatefulWidget {
  final String pays;
  const PaysDetailsPage(this.pays, {super.key});

  @override
  State<PaysDetailsPage> createState() => _PaysDetailsPageState();
}

class _PaysDetailsPageState extends State<PaysDetailsPage> {
  Map<String, dynamic>? countryData;
  bool isLoading = true;
  String? errorMessage;

  // Traductions simples pour démo
  Map<String, String> regionTraductions = {
    "Africa": "إفريقيا",
    "Americas": "الأمريكتين",
    "Asia": "آسيا",
    "Europe": "أوروبا",
    "Oceania": "أوقيانوسيا",
    "Antarctic": "أنتاركتيكا"
  };

  String traduireRegion(String region) {
    return regionTraductions[region] ?? region;
  }

  String traduireLangues(Map<String, dynamic>? langues) {
    if (langues == null) return 'غير متوفرة';
    return langues.values.map((e) => traduireLangue(e)).join(', ');
  }

  String traduireLangue(String langue) {
    Map<String, String> languesAr = {
      'English': 'الإنجليزية',
      'French': 'الفرنسية',
      'Arabic': 'العربية',
      'Spanish': 'الإسبانية',
      'Portuguese': 'البرتغالية',
      'German': 'الألمانية',
      'Italian': 'الإيطالية',
      'Russian': 'الروسية',
    };
    return languesAr[langue] ?? langue;
  }

  String traduireMonnaie(Map<String, dynamic>? monnaie) {
    if (monnaie == null || monnaie.isEmpty) return 'غير متوفرة';
    var nom = monnaie.values.first['name'];
    Map<String, String> monnaiesAr = {
      'Euro': 'اليورو',
      'US dollar': 'الدولار الأمريكي',
      'Pound sterling': 'الجنيه الإسترليني',
      'Yen': 'الين الياباني',
      'Tunisian dinar': 'الدينار التونسي',
    };
    return monnaiesAr[nom] ?? nom;
  }

  @override
  void initState() {
    super.initState();
    fetchCountryData(widget.pays);
  }

  Future<void> fetchCountryData(String countryName) async {
    final url = 'https://restcountries.com/v3.1/name/$countryName';
    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final decodedBody = utf8.decode(response.bodyBytes);
        final List data = json.decode(decodedBody);
        setState(() {
          countryData = data[0];
          isLoading = false;
        });
      } else {
        setState(() {
          errorMessage = 'Pays non trouvé';
          isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        errorMessage = 'Erreur lors de la récupération des données';
        isLoading = false;
      });
    }
  }

  Widget infoRow(String label, String value, IconData icon, {TextDirection direction = TextDirection.ltr}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Directionality(
        textDirection: direction,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: Color(0xFF3F51B5), size: 22),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                "$label : $value",
                style: TextStyle(
                  fontSize: 15,
                  color: Colors.black87,
                  fontWeight: FontWeight.w500,
                  fontFamily: 'Roboto',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF5F7FA), // Light background for contrast
      appBar: AppBar(
        title: Text(
          'Détails du pays',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: Colors.white,
            fontFamily: 'Roboto',
          ),
        ),
        backgroundColor: Color(0xFF3F51B5), // Deep indigo
        elevation: 0,
        centerTitle: true,
        iconTheme: IconThemeData(color: Colors.white),
      ),
      body: isLoading
          ? Center(child: CircularProgressIndicator(color: Color(0xFF3F51B5)))
          : errorMessage != null
          ? Center(
        child: Text(
          errorMessage!,
          style: TextStyle(
            fontSize: 18,
            color: Colors.red.shade400,
            fontWeight: FontWeight.w500,
          ),
        ),
      )
          : countryData == null
          ? Center(
        child: Text(
          "Aucune donnée",
          style: TextStyle(
            fontSize: 18,
            color: Colors.grey.shade600,
          ),
        ),
      )
          : SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Drapeau
            Container(
              width: 220,
              height: 140,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Color(0xFF3F51B5).withOpacity(0.5), width: 1.5),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 8,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.network(
                  countryData!['flags']['png'],
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Center(
                    child: Icon(Icons.error, color: Colors.red.shade400, size: 40),
                  ),
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return Center(child: CircularProgressIndicator(color: Color(0xFF3F51B5)));
                  },
                ),
              ),
            ),
            const SizedBox(height: 20),
            // Nom du pays (English + Arabic)
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  countryData!['name']['common'],
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF3F51B5),
                    fontFamily: 'Roboto',
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  "(${countryData!['translations']?['ara']?['common'] ?? countryData!['name']['common']})",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF3F51B5).withOpacity(0.85),
                    fontFamily: 'Roboto',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            // Deux colonnes : FR & AR
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Colonne FR
                Expanded(
                  child: Card(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    elevation: 4,
                    color: Colors.white,
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Informations",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF3F51B5),
                              fontFamily: 'Roboto',
                            ),
                          ),
                          const SizedBox(height: 12),
                          infoRow("Capitale", countryData!['capital']?[0] ?? 'N/A', Icons.location_city),
                          infoRow("Région", countryData!['region'], Icons.map),
                          infoRow("Population", countryData!['population'].toString(), Icons.people),
                          infoRow("Langue(s)", countryData!['languages']?.values.join(', ') ?? 'N/A', Icons.language),
                          infoRow("Monnaie", countryData!['currencies']?.values.first['name'] ?? 'N/A', Icons.attach_money),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                // Colonne AR
                Expanded(
                  child: Card(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    elevation: 4,
                    color: Colors.white,
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Directionality(
                            textDirection: TextDirection.rtl,
                            child: Text(
                              "المعلومات",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF3F51B5),
                                fontFamily: 'Roboto',
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
                          infoRow("اسم البلد", countryData!['translations']?['ara']?['common'] ?? countryData!['name']['common'], Icons.location_city, direction: TextDirection.rtl),
                          infoRow("العاصمة", countryData!['translations']?['ara']?['capital'] ?? countryData!['capital']?[0] ?? 'غير متوفرة', Icons.location_city, direction: TextDirection.rtl),
                          infoRow("المنطقة", traduireRegion(countryData!['region']), Icons.map, direction: TextDirection.rtl),
                          infoRow("عدد السكان", countryData!['population'].toString(), Icons.people, direction: TextDirection.rtl),
                          infoRow("اللغة", traduireLangues(countryData!['languages']), Icons.language, direction: TextDirection.rtl),
                          infoRow("العملة", traduireMonnaie(countryData!['currencies']), Icons.attach_money, direction: TextDirection.rtl),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}